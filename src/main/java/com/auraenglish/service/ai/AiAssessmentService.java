package com.auraenglish.service.ai;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.http.*;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.*;
import java.util.concurrent.CompletableFuture;

@Service
public class AiAssessmentService {
    
    private static final Logger log = LoggerFactory.getLogger(AiAssessmentService.class);
    
    @Value("${deepseek.api.key:}")
    private String apiKey;
    
    @Value("${deepseek.api.url:https://api.deepseek.com/v1/chat/completions}")
    private String apiUrl;
    
    private final RestTemplate restTemplate;
    private final ObjectMapper objectMapper;
    
    public AiAssessmentService(RestTemplate restTemplate, ObjectMapper objectMapper) {
        this.restTemplate = restTemplate;
        this.objectMapper = objectMapper;
    }
    
    public static class AssessmentResult {
        private Double pronunciationScore;
        private Double grammarScore;
        private Double logicScore;
        private Double totalScore;
        private String feedback;
        private List<String> suggestions;
        private Boolean passed;
        
        public AssessmentResult() {
        }
        
        public AssessmentResult(Double pronunciationScore, Double grammarScore, Double logicScore,
                               Double totalScore, String feedback, List<String> suggestions, Boolean passed) {
            this.pronunciationScore = pronunciationScore;
            this.grammarScore = grammarScore;
            this.logicScore = logicScore;
            this.totalScore = totalScore;
            this.feedback = feedback;
            this.suggestions = suggestions;
            this.passed = passed;
        }
        
        public Double getPronunciationScore() {
            return pronunciationScore;
        }
        
        public void setPronunciationScore(Double pronunciationScore) {
            this.pronunciationScore = pronunciationScore;
        }
        
        public Double getGrammarScore() {
            return grammarScore;
        }
        
        public void setGrammarScore(Double grammarScore) {
            this.grammarScore = grammarScore;
        }
        
        public Double getLogicScore() {
            return logicScore;
        }
        
        public void setLogicScore(Double logicScore) {
            this.logicScore = logicScore;
        }
        
        public Double getTotalScore() {
            return totalScore;
        }
        
        public void setTotalScore(Double totalScore) {
            this.totalScore = totalScore;
        }
        
        public String getFeedback() {
            return feedback;
        }
        
        public void setFeedback(String feedback) {
            this.feedback = feedback;
        }
        
        public List<String> getSuggestions() {
            return suggestions;
        }
        
        public void setSuggestions(List<String> suggestions) {
            this.suggestions = suggestions;
        }
        
        public Boolean getPassed() {
            return passed;
        }
        
        public void setPassed(Boolean passed) {
            this.passed = passed;
        }
    }
    
    public static class WeightConfig {
        private Double alpha = 0.7;
        private Double beta = 0.2;
        private Double gamma = 0.1;
        
        public WeightConfig() {
        }
        
        public WeightConfig(Double alpha, Double beta, Double gamma) {
            this.alpha = alpha;
            this.beta = beta;
            this.gamma = gamma;
        }
        
        public static WeightConfig forPrimarySchool() {
            return new WeightConfig(0.7, 0.2, 0.1);
        }
        
        public static WeightConfig forMiddleSchool() {
            return new WeightConfig(0.5, 0.3, 0.2);
        }
        
        public static WeightConfig forHighSchool() {
            return new WeightConfig(0.3, 0.3, 0.4);
        }
        
        public Double getAlpha() {
            return alpha;
        }
        
        public void setAlpha(Double alpha) {
            this.alpha = alpha;
        }
        
        public Double getBeta() {
            return beta;
        }
        
        public void setBeta(Double beta) {
            this.beta = beta;
        }
        
        public Double getGamma() {
            return gamma;
        }
        
        public void setGamma(Double gamma) {
            this.gamma = gamma;
        }
    }
    
    @Cacheable(value = "aiResponses", key = "#userAnswer + '_' + #correctAnswer")
    public AssessmentResult assessAnswer(String userAnswer, String correctAnswer, String schoolStage) {
        log.info("Assessing answer for stage: {}", schoolStage);
        
        WeightConfig weightConfig = getWeightConfig(schoolStage);
        
        try {
            Map<String, Object> pronunciationResult = assessPronunciation(userAnswer);
            Map<String, Object> grammarResult = assessGrammar(userAnswer);
            Map<String, Object> logicResult = assessLogic(userAnswer, correctAnswer);
            
            Double pronunciationScore = (Double) pronunciationResult.getOrDefault("score", 0.0);
            Double grammarScore = (Double) grammarResult.getOrDefault("score", 0.0);
            Double logicScore = (Double) logicResult.getOrDefault("score", 0.0);
            
            Double totalScore = calculateWeightedScore(
                pronunciationScore, grammarScore, logicScore, weightConfig
            );
            
            Boolean passed = totalScore >= 60.0;
            
            String feedback = generateFeedback(pronunciationResult, grammarResult, logicResult, totalScore);
            List<String> suggestions = generateSuggestions(pronunciationResult, grammarResult, logicResult);
            
            return new AssessmentResult(
                pronunciationScore, grammarScore, logicScore,
                totalScore, feedback, suggestions, passed
            );
            
        } catch (Exception e) {
            log.error("Error assessing answer: {}", e.getMessage());
            return createDefaultResult();
        }
    }
    
    @Async("aiTaskExecutor")
    public CompletableFuture<AssessmentResult> assessAnswerAsync(String userAnswer, String correctAnswer, String schoolStage) {
        return CompletableFuture.completedFuture(
            assessAnswer(userAnswer, correctAnswer, schoolStage)
        );
    }
    
    private WeightConfig getWeightConfig(String schoolStage) {
        if (schoolStage == null) {
            return WeightConfig.forPrimarySchool();
        }
        
        switch (schoolStage.toLowerCase()) {
            case "primary":
            case "小学":
                return WeightConfig.forPrimarySchool();
            case "middle":
            case "初中":
                return WeightConfig.forMiddleSchool();
            case "high":
            case "高中":
                return WeightConfig.forHighSchool();
            default:
                return WeightConfig.forPrimarySchool();
        }
    }
    
    private Double calculateWeightedScore(Double pronunciation, Double grammar, Double logic, WeightConfig config) {
        return config.getAlpha() * pronunciation +
               config.getBeta() * grammar +
               config.getGamma() * logic;
    }
    
    private Map<String, Object> assessPronunciation(String answer) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            String prompt = String.format(
                "Assess the pronunciation quality of this English text on a scale of 0-100. " +
                "Consider word clarity, stress patterns, and natural flow. " +
                "Text: \"%s\". Return only a JSON object with 'score' (number) and 'feedback' (string).",
                answer
            );
            
            String aiResponse = callDeepSeekAPI(prompt);
            Map<String, Object> parsed = objectMapper.readValue(aiResponse, Map.class);
            
            result.put("score", parsed.getOrDefault("score", 70.0));
            result.put("feedback", parsed.getOrDefault("feedback", "Good pronunciation effort!"));
            
        } catch (Exception e) {
            log.warn("Failed to assess pronunciation via AI, using default: {}", e.getMessage());
            result.put("score", 70.0);
            result.put("feedback", "Unable to assess pronunciation");
        }
        
        return result;
    }
    
    private Map<String, Object> assessGrammar(String answer) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            String prompt = String.format(
                "Assess the grammar correctness of this English text on a scale of 0-100. " +
                "Check for subject-verb agreement, tense usage, and sentence structure. " +
                "Text: \"%s\". Return only a JSON object with 'score' (number) and 'feedback' (string).",
                answer
            );
            
            String aiResponse = callDeepSeekAPI(prompt);
            Map<String, Object> parsed = objectMapper.readValue(aiResponse, Map.class);
            
            result.put("score", parsed.getOrDefault("score", 75.0));
            result.put("feedback", parsed.getOrDefault("feedback", "Grammar is acceptable."));
            
        } catch (Exception e) {
            log.warn("Failed to assess grammar via AI, using default: {}", e.getMessage());
            result.put("score", 75.0);
            result.put("feedback", "Unable to assess grammar");
        }
        
        return result;
    }
    
    private Map<String, Object> assessLogic(String userAnswer, String correctAnswer) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            String prompt = String.format(
                "Compare the semantic meaning and logical correctness of these two English texts. " +
                "User answer: \"%s\". Correct answer: \"%s\". " +
                "Score the logic and meaning match on a scale of 0-100. " +
                "Return only a JSON object with 'score' (number) and 'feedback' (string).",
                userAnswer, correctAnswer
            );
            
            String aiResponse = callDeepSeekAPI(prompt);
            Map<String, Object> parsed = objectMapper.readValue(aiResponse, Map.class);
            
            result.put("score", parsed.getOrDefault("score", 80.0));
            result.put("feedback", parsed.getOrDefault("feedback", "Meaning is conveyed correctly."));
            
        } catch (Exception e) {
            log.warn("Failed to assess logic via AI, using default: {}", e.getMessage());
            result.put("score", 80.0);
            result.put("feedback", "Unable to assess logic");
        }
        
        return result;
    }
    
    private String callDeepSeekAPI(String prompt) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            headers.setBearerAuth(apiKey);
            
            Map<String, Object> message = new HashMap<>();
            message.put("role", "user");
            message.put("content", prompt);
            
            Map<String, Object> requestBody = new HashMap<>();
            requestBody.put("model", "deepseek-chat");
            requestBody.put("messages", Collections.singletonList(message));
            requestBody.put("temperature", 0.7);
            requestBody.put("max_tokens", 500);
            
            HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);
            
            ResponseEntity<Map> response = restTemplate.exchange(
                apiUrl,
                HttpMethod.POST,
                entity,
                Map.class
            );
            
            if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
                Map<String, Object> body = response.getBody();
                List<Map<String, Object>> choices = (List<Map<String, Object>>) body.get("choices");
                if (choices != null && !choices.isEmpty()) {
                    Map<String, Object> choice = choices.get(0);
                    Map<String, Object> messageObj = (Map<String, Object>) choice.get("message");
                    return (String) messageObj.get("content");
                }
            }
            
        } catch (Exception e) {
            log.error("Error calling DeepSeek API: {}", e.getMessage());
        }
        
        return "{\"score\": 75, \"feedback\": \"API call failed\"}";
    }
    
    private String generateFeedback(Map<String, Object> pronunciation, Map<String, Object> grammar,
                                   Map<String, Object> logic, Double totalScore) {
        StringBuilder feedback = new StringBuilder();
        
        if (totalScore >= 90) {
            feedback.append("Excellent! ");
        } else if (totalScore >= 70) {
            feedback.append("Good job! ");
        } else if (totalScore >= 60) {
            feedback.append("Passed! ");
        } else {
            feedback.append("Keep practicing! ");
        }
        
        feedback.append(pronunciation.get("feedback")).append(" ");
        feedback.append(grammar.get("feedback")).append(" ");
        feedback.append(logic.get("feedback"));
        
        return feedback.toString();
    }
    
    private List<String> generateSuggestions(Map<String, Object> pronunciation, Map<String, Object> grammar,
                                            Map<String, Object> logic) {
        List<String> suggestions = new ArrayList<>();
        
        Double pronunciationScore = (Double) pronunciation.get("score");
        Double grammarScore = (Double) grammar.get("score");
        Double logicScore = (Double) logic.get("score");
        
        if (pronunciationScore < 70) {
            suggestions.add("Practice pronunciation by listening to native speakers");
        }
        
        if (grammarScore < 70) {
            suggestions.add("Review basic grammar rules and sentence structures");
        }
        
        if (logicScore < 70) {
            suggestions.add("Focus on understanding the meaning and context of sentences");
        }
        
        return suggestions;
    }
    
    private AssessmentResult createDefaultResult() {
        return new AssessmentResult(
            70.0, 70.0, 70.0, 70.0,
            "Assessment completed with default scores",
            Collections.singletonList("Continue practicing to improve your skills"),
            true
        );
    }
    
    public AssessmentResult assessSpokenAnswer(String audioTranscript, String correctAnswer, String schoolStage) {
        return assessAnswer(audioTranscript, correctAnswer, schoolStage);
    }
    
    @Async("aiTaskExecutor")
    public CompletableFuture<AssessmentResult> assessSpokenAnswerAsync(String audioTranscript, String correctAnswer, String schoolStage) {
        return CompletableFuture.completedFuture(
            assessSpokenAnswer(audioTranscript, correctAnswer, schoolStage)
        );
    }
}
