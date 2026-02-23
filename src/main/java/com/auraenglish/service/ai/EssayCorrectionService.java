package com.auraenglish.service.ai;

import com.auraenglish.config.DeepSeekConfig;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.http.*;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.*;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.TimeUnit;

@Service
public class EssayCorrectionService {
    
    private static final Logger log = LoggerFactory.getLogger(EssayCorrectionService.class);
    
    private final DeepSeekConfig deepSeekConfig;
    private final RestTemplate restTemplate;
    private final ObjectMapper objectMapper;
    private final StringRedisTemplate redisTemplate;
    
    private static final String CACHE_PREFIX = "ai:essay:";
    private static final int CACHE_TTL_HOURS = 72;
    
    public EssayCorrectionService(DeepSeekConfig deepSeekConfig, RestTemplate restTemplate,
                                 ObjectMapper objectMapper, StringRedisTemplate redisTemplate) {
        this.deepSeekConfig = deepSeekConfig;
        this.restTemplate = restTemplate;
        this.objectMapper = objectMapper;
        this.redisTemplate = redisTemplate;
    }
    
    @Cacheable(value = "essayCorrections", key = "#essay.hashCode() + #topic.hashCode()")
    public Map<String, Object> correctEssay(String essay, String topic, String userId) {
        try {
            String cacheKey = buildCacheKey(essay, topic);
            String cachedResult = redisTemplate.opsForValue().get(cacheKey);
            
            if (cachedResult != null) {
                log.debug("Using cached essay correction result");
                return objectMapper.readValue(cachedResult, Map.class);
            }
            
            String prompt = buildCorrectionPrompt(essay, topic);
            
            Map<String, Object> requestBody = new HashMap<>();
            requestBody.put("model", deepSeekConfig.getModel());
            requestBody.put("temperature", 0.3);
            requestBody.put("max_tokens", 2000);
            requestBody.put("messages", List.of(
                    Map.of("role", "system", "content", getSystemPrompt()),
                    Map.of("role", "user", "content", prompt)
            ));
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            headers.setBearerAuth(deepSeekConfig.getApiKey());
            
            HttpEntity<String> entity = new HttpEntity<>(objectMapper.writeValueAsString(requestBody), headers);
            
            ResponseEntity<String> response = restTemplate.exchange(
                    deepSeekConfig.getApiUrl(),
                    HttpMethod.POST,
                    entity,
                    String.class
            );
            
            JsonNode responseJson = objectMapper.readTree(response.getBody());
            String aiResponse = responseJson.path("choices").get(0).path("message").path("content").asText();
            
            Map<String, Object> result = parseCorrectionResult(aiResponse, essay);
            
            String resultJson = objectMapper.writeValueAsString(result);
            redisTemplate.opsForValue().set(cacheKey, resultJson, CACHE_TTL_HOURS, TimeUnit.HOURS);
            
            log.info("Essay correction completed for user {}, score: {}", userId, result.get("overallScore"));
            
            return result;
            
        } catch (Exception e) {
            log.error("Essay correction failed: {}", e.getMessage());
            throw new RuntimeException("作文批改服务暂时不可用: " + e.getMessage());
        }
    }
    
    private String getSystemPrompt() {
        return """
                You are an experienced English teacher specializing in correcting student essays.
                Your task is to evaluate the essay based on the following criteria:
                
                1. Content (内容完整性): Does the essay address the topic? Is the content relevant and complete?
                2. Grammar (语法正确性): Are there grammatical errors? Are sentence structures correct?
                3. Vocabulary (词汇丰富度): Is the vocabulary varied and appropriate?
                4. Coherence (逻辑连贯性): Is the essay well-organized? Do ideas flow logically?
                5. Structure (结构完整性): Does the essay have a clear introduction, body, and conclusion?
                
                Please provide your feedback in the following JSON format:
                {
                    "overallScore": <number 0-100>,
                    "content": {
                        "score": <number 0-20>,
                        "feedback": "<specific feedback>"
                    },
                    "grammar": {
                        "score": <number 0-20>,
                        "errors": [
                            {
                                "original": "<error sentence>",
                                "correction": "<corrected sentence>",
                                "explanation": "<why it's wrong>"
                            }
                        ]
                    },
                    "vocabulary": {
                        "score": <number 0-20>,
                        "feedback": "<feedback on vocabulary usage>",
                        "suggestions": ["<word1>", "<word2>"]
                    },
                    "coherence": {
                        "score": <number 0-20>,
                        "feedback": "<feedback on logical flow>"
                    },
                    "structure": {
                        "score": <number 0-20>,
                        "feedback": "<feedback on essay structure>"
                    },
                    "improvedVersion": "<a revised version of the essay>",
                    "summary": "<overall summary and suggestions for improvement>"
                }
                
                Be encouraging but honest in your feedback. Provide specific examples and suggestions.
                """;
    }
    
    private String buildCorrectionPrompt(String essay, String topic) {
        StringBuilder prompt = new StringBuilder();
        prompt.append("Please correct and evaluate the following English essay.\n\n");
        
        if (topic != null && !topic.isEmpty()) {
            prompt.append("Topic: ").append(topic).append("\n\n");
        }
        
        prompt.append("Essay:\n").append(essay).append("\n\n");
        prompt.append("Please provide detailed feedback in the specified JSON format.");
        
        return prompt.toString();
    }
    
    private Map<String, Object> parseCorrectionResult(String aiResponse, String originalEssay) {
        try {
            String jsonContent = extractJsonFromResponse(aiResponse);
            
            JsonNode jsonNode = objectMapper.readTree(jsonContent);
            
            Map<String, Object> result = new HashMap<>();
            
            result.put("overallScore", jsonNode.path("overallScore").asDouble(0));
            
            Map<String, Object> content = new HashMap<>();
            content.put("score", jsonNode.path("content").path("score").asDouble(0));
            content.put("feedback", jsonNode.path("content").path("feedback").asText(""));
            result.put("content", content);
            
            Map<String, Object> grammar = new HashMap<>();
            grammar.put("score", jsonNode.path("grammar").path("score").asDouble(0));
            List<Map<String, String>> errors = new ArrayList<>();
            JsonNode errorsNode = jsonNode.path("grammar").path("errors");
            if (errorsNode.isArray()) {
                for (JsonNode error : errorsNode) {
                    Map<String, String> errorMap = new HashMap<>();
                    errorMap.put("original", error.path("original").asText(""));
                    errorMap.put("correction", error.path("correction").asText(""));
                    errorMap.put("explanation", error.path("explanation").asText(""));
                    errors.add(errorMap);
                }
            }
            grammar.put("errors", errors);
            result.put("grammar", grammar);
            
            Map<String, Object> vocabulary = new HashMap<>();
            vocabulary.put("score", jsonNode.path("vocabulary").path("score").asDouble(0));
            vocabulary.put("feedback", jsonNode.path("vocabulary").path("feedback").asText(""));
            List<String> suggestions = new ArrayList<>();
            JsonNode suggestionsNode = jsonNode.path("vocabulary").path("suggestions");
            if (suggestionsNode.isArray()) {
                for (JsonNode suggestion : suggestionsNode) {
                    suggestions.add(suggestion.asText());
                }
            }
            vocabulary.put("suggestions", suggestions);
            result.put("vocabulary", vocabulary);
            
            Map<String, Object> coherence = new HashMap<>();
            coherence.put("score", jsonNode.path("coherence").path("score").asDouble(0));
            coherence.put("feedback", jsonNode.path("coherence").path("feedback").asText(""));
            result.put("coherence", coherence);
            
            Map<String, Object> structure = new HashMap<>();
            structure.put("score", jsonNode.path("structure").path("score").asDouble(0));
            structure.put("feedback", jsonNode.path("structure").path("feedback").asText(""));
            result.put("structure", structure);
            
            result.put("improvedVersion", jsonNode.path("improvedVersion").asText(""));
            result.put("summary", jsonNode.path("summary").asText(""));
            
            result.put("wordCount", originalEssay.split("\\s+").length);
            result.put("level", getScoreLevel((Double) result.get("overallScore")));
            
            return result;
            
        } catch (Exception e) {
            log.error("Failed to parse correction result: {}", e.getMessage());
            
            Map<String, Object> result = new HashMap<>();
            result.put("overallScore", 0);
            result.put("error", "解析批改结果失败");
            result.put("rawResponse", aiResponse);
            return result;
        }
    }
    
    private String extractJsonFromResponse(String response) {
        int startIndex = response.indexOf('{');
        int endIndex = response.lastIndexOf('}');
        
        if (startIndex >= 0 && endIndex > startIndex) {
            return response.substring(startIndex, endIndex + 1);
        }
        
        return response;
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
    
    private String buildCacheKey(String essay, String topic) {
        String content = essay + (topic != null ? topic : "");
        return CACHE_PREFIX + content.hashCode();
    }
}
