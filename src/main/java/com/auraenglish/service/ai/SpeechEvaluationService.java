package com.auraenglish.service.ai;

import com.auraenglish.config.BaiduSpeechConfig;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.Base64;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

@Service
public class SpeechEvaluationService {
    
    private static final Logger log = LoggerFactory.getLogger(SpeechEvaluationService.class);
    
    private final BaiduSpeechConfig baiduConfig;
    private final RestTemplate restTemplate;
    private final ObjectMapper objectMapper;
    private final StringRedisTemplate redisTemplate;
    
    private static final String TOKEN_CACHE_KEY = "baidu:speech:token";
    private static final int TOKEN_EXPIRE_BUFFER = 300;
    
    public SpeechEvaluationService(BaiduSpeechConfig baiduConfig, RestTemplate restTemplate,
                                   ObjectMapper objectMapper, StringRedisTemplate redisTemplate) {
        this.baiduConfig = baiduConfig;
        this.restTemplate = restTemplate;
        this.objectMapper = objectMapper;
        this.redisTemplate = redisTemplate;
    }
    
    public Map<String, Object> evaluateSpeech(String audioBase64, String referenceText, String userId) {
        try {
            String accessToken = getAccessToken();
            
            Map<String, Object> requestBody = new HashMap<>();
            requestBody.put("format", "pcm");
            requestBody.put("rate", 16000);
            requestBody.put("channel", 1);
            requestBody.put("cuid", userId);
            requestBody.put("token", accessToken);
            requestBody.put("speech", audioBase64);
            requestBody.put("len", audioBase64.length());
            
            if (referenceText != null && !referenceText.isEmpty()) {
                requestBody.put("ref_text", referenceText);
            }
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            
            HttpEntity<String> entity = new HttpEntity<>(objectMapper.writeValueAsString(requestBody), headers);
            
            ResponseEntity<String> response = restTemplate.exchange(
                    baiduConfig.getApiUrl(),
                    HttpMethod.POST,
                    entity,
                    String.class
            );
            
            JsonNode responseJson = objectMapper.readTree(response.getBody());
            
            if (responseJson.has("err_no") && responseJson.get("err_no").asInt() != 0) {
                throw new RuntimeException("语音评测失败: " + responseJson.get("err_msg").asText());
            }
            
            Map<String, Object> result = parseEvaluationResult(responseJson);
            
            log.info("Speech evaluation completed for user {}, score: {}", userId, result.get("overallScore"));
            
            return result;
            
        } catch (Exception e) {
            log.error("Speech evaluation failed: {}", e.getMessage());
            throw new RuntimeException("语音评测服务暂时不可用: " + e.getMessage());
        }
    }
    
    private String getAccessToken() {
        String cachedToken = redisTemplate.opsForValue().get(TOKEN_CACHE_KEY);
        
        if (cachedToken != null) {
            return cachedToken;
        }
        
        try {
            String url = String.format("%s?grant_type=client_credentials&client_id=%s&client_secret=%s",
                    baiduConfig.getTokenUrl(),
                    baiduConfig.getApiKey(),
                    baiduConfig.getSecretKey());
            
            ResponseEntity<String> response = restTemplate.getForEntity(url, String.class);
            
            JsonNode jsonNode = objectMapper.readTree(response.getBody());
            String accessToken = jsonNode.get("access_token").asText();
            int expiresIn = jsonNode.get("expires_in").asInt();
            
            redisTemplate.opsForValue().set(
                    TOKEN_CACHE_KEY,
                    accessToken,
                    expiresIn - TOKEN_EXPIRE_BUFFER,
                    TimeUnit.SECONDS
            );
            
            log.info("Baidu speech access token obtained and cached");
            
            return accessToken;
            
        } catch (Exception e) {
            log.error("Failed to get Baidu access token: {}", e.getMessage());
            throw new RuntimeException("获取百度语音服务授权失败");
        }
    }
    
    private Map<String, Object> parseEvaluationResult(JsonNode responseJson) {
        Map<String, Object> result = new HashMap<>();
        
        if (responseJson.has("results")) {
            JsonNode results = responseJson.get("results");
            
            double overallScore = 0.0;
            double accuracy = 0.0;
            double fluency = 0.0;
            double completeness = 0.0;
            
            if (results.has("overall")) {
                overallScore = results.get("overall").asDouble();
            }
            
            if (results.has("accuracy")) {
                accuracy = results.get("accuracy").asDouble();
            }
            
            if (results.has("fluency")) {
                fluency = results.get("fluency").asDouble();
            }
            
            if (results.has("completeness")) {
                completeness = results.get("completeness").asDouble();
            }
            
            result.put("overallScore", overallScore);
            result.put("accuracy", accuracy);
            result.put("fluency", fluency);
            result.put("completeness", completeness);
            result.put("pronunciation", (accuracy + fluency) / 2);
            
            String level = getScoreLevel(overallScore);
            result.put("level", level);
            
            if (results.has("words") && results.get("words").isArray()) {
                StringBuilder feedback = new StringBuilder();
                for (JsonNode word : results.get("words")) {
                    if (word.has("score") && word.get("score").asDouble() < 60) {
                        feedback.append("单词 '").append(word.get("word").asText()).append("' 发音需要加强; ");
                    }
                }
                result.put("feedback", feedback.toString());
            }
        } else {
            result.put("overallScore", 0.0);
            result.put("accuracy", 0.0);
            result.put("fluency", 0.0);
            result.put("completeness", 0.0);
            result.put("pronunciation", 0.0);
            result.put("level", "D");
            result.put("feedback", "评测结果解析失败");
        }
        
        return result;
    }
    
    private String getScoreLevel(double score) {
        if (score >= 90) return "A+";
        if (score >= 85) return "A";
        if (score >= 80) return "B+";
        if (score >= 75) return "B";
        if (score >= 70) return "C+";
        if (score >= 60) return "C";
        return "D";
    }
    
    public Map<String, Object> quickEvaluate(String audioBase64, String userId) {
        return evaluateSpeech(audioBase64, null, userId);
    }
}
