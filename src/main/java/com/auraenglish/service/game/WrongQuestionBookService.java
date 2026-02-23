package com.auraenglish.service.game;

import com.auraenglish.entity.LevelSession;
import com.auraenglish.repository.LevelSessionRepository;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class WrongQuestionBookService {
    
    private static final Logger log = LoggerFactory.getLogger(WrongQuestionBookService.class);
    
    private final LevelSessionRepository levelSessionRepository;
    private final ObjectMapper objectMapper;
    
    public WrongQuestionBookService(LevelSessionRepository levelSessionRepository, ObjectMapper objectMapper) {
        this.levelSessionRepository = levelSessionRepository;
        this.objectMapper = objectMapper;
    }
    
    public static class WrongQuestion {
        private Long questionId;
        private String questionContent;
        private String userAnswer;
        private String correctAnswer;
        private String wrongType;
        private Integer wrongCount;
        private Date lastWrongTime;
        private String stage;
        private Long levelId;
        private String aiFeedback;
        
        public WrongQuestion() {
        }
        
        public WrongQuestion(Long questionId, String questionContent, String userAnswer, String correctAnswer,
                           String wrongType, Integer wrongCount, Date lastWrongTime, String stage,
                           Long levelId, String aiFeedback) {
            this.questionId = questionId;
            this.questionContent = questionContent;
            this.userAnswer = userAnswer;
            this.correctAnswer = correctAnswer;
            this.wrongType = wrongType;
            this.wrongCount = wrongCount;
            this.lastWrongTime = lastWrongTime;
            this.stage = stage;
            this.levelId = levelId;
            this.aiFeedback = aiFeedback;
        }
        
        public Long getQuestionId() {
            return questionId;
        }
        
        public void setQuestionId(Long questionId) {
            this.questionId = questionId;
        }
        
        public String getQuestionContent() {
            return questionContent;
        }
        
        public void setQuestionContent(String questionContent) {
            this.questionContent = questionContent;
        }
        
        public String getUserAnswer() {
            return userAnswer;
        }
        
        public void setUserAnswer(String userAnswer) {
            this.userAnswer = userAnswer;
        }
        
        public String getCorrectAnswer() {
            return correctAnswer;
        }
        
        public void setCorrectAnswer(String correctAnswer) {
            this.correctAnswer = correctAnswer;
        }
        
        public String getWrongType() {
            return wrongType;
        }
        
        public void setWrongType(String wrongType) {
            this.wrongType = wrongType;
        }
        
        public Integer getWrongCount() {
            return wrongCount;
        }
        
        public void setWrongCount(Integer wrongCount) {
            this.wrongCount = wrongCount;
        }
        
        public Date getLastWrongTime() {
            return lastWrongTime;
        }
        
        public void setLastWrongTime(Date lastWrongTime) {
            this.lastWrongTime = lastWrongTime;
        }
        
        public String getStage() {
            return stage;
        }
        
        public void setStage(String stage) {
            this.stage = stage;
        }
        
        public Long getLevelId() {
            return levelId;
        }
        
        public void setLevelId(Long levelId) {
            this.levelId = levelId;
        }
        
        public String getAiFeedback() {
            return aiFeedback;
        }
        
        public void setAiFeedback(String aiFeedback) {
            this.aiFeedback = aiFeedback;
        }
    }
    
    public static class WrongQuestionStats {
        private Integer totalWrongQuestions;
        private Map<String, Integer> wrongByStage;
        private Map<String, Integer> wrongByType;
        private List<WrongQuestion> frequentWrongQuestions;
        
        public WrongQuestionStats() {
        }
        
        public WrongQuestionStats(Integer totalWrongQuestions, Map<String, Integer> wrongByStage,
                                 Map<String, Integer> wrongByType, List<WrongQuestion> frequentWrongQuestions) {
            this.totalWrongQuestions = totalWrongQuestions;
            this.wrongByStage = wrongByStage;
            this.wrongByType = wrongByType;
            this.frequentWrongQuestions = frequentWrongQuestions;
        }
        
        public Integer getTotalWrongQuestions() {
            return totalWrongQuestions;
        }
        
        public void setTotalWrongQuestions(Integer totalWrongQuestions) {
            this.totalWrongQuestions = totalWrongQuestions;
        }
        
        public Map<String, Integer> getWrongByStage() {
            return wrongByStage;
        }
        
        public void setWrongByStage(Map<String, Integer> wrongByStage) {
            this.wrongByStage = wrongByStage;
        }
        
        public Map<String, Integer> getWrongByType() {
            return wrongByType;
        }
        
        public void setWrongByType(Map<String, Integer> wrongByType) {
            this.wrongByType = wrongByType;
        }
        
        public List<WrongQuestion> getFrequentWrongQuestions() {
            return frequentWrongQuestions;
        }
        
        public void setFrequentWrongQuestions(List<WrongQuestion> frequentWrongQuestions) {
            this.frequentWrongQuestions = frequentWrongQuestions;
        }
    }
    
    @Cacheable(value = "wrongQuestions", key = "#userId")
    public List<WrongQuestion> getWrongQuestions(Long userId) {
        log.info("Getting wrong questions for user: {}", userId);
        
        List<LevelSession> sessions = levelSessionRepository.findSessionsWithWrongQuestions(userId);
        
        Map<Long, WrongQuestion> wrongQuestionMap = new HashMap<>();
        
        for (LevelSession session : sessions) {
            try {
                List<Map<String, Object>> wrongQuestions = parseWrongQuestions(session.getWrongQuestions());
                
                for (Map<String, Object> wq : wrongQuestions) {
                    Long questionId = Long.valueOf(wq.get("questionId").toString());
                    
                    WrongQuestion existing = wrongQuestionMap.get(questionId);
                    if (existing != null) {
                        existing.setWrongCount(existing.getWrongCount() + 1);
                        existing.setLastWrongTime(new Date());
                    } else {
                        WrongQuestion wrongQuestion = new WrongQuestion(
                            questionId,
                            (String) wq.get("questionContent"),
                            (String) wq.get("userAnswer"),
                            (String) wq.get("correctAnswer"),
                            (String) wq.getOrDefault("wrongType", "UNKNOWN"),
                            1,
                            new Date(),
                            session.getStage(),
                            session.getLevelId(),
                            (String) wq.get("aiFeedback")
                        );
                        wrongQuestionMap.put(questionId, wrongQuestion);
                    }
                }
            } catch (Exception e) {
                log.error("Error parsing wrong questions for session {}: {}", session.getSessionId(), e.getMessage());
            }
        }
        
        return new ArrayList<>(wrongQuestionMap.values());
    }
    
    public List<WrongQuestion> getWrongQuestionsByStage(Long userId, String stage) {
        return getWrongQuestions(userId).stream()
            .filter(wq -> stage.equals(wq.getStage()))
            .collect(Collectors.toList());
    }
    
    public List<WrongQuestion> getWrongQuestionsByType(Long userId, String wrongType) {
        return getWrongQuestions(userId).stream()
            .filter(wq -> wrongType.equals(wq.getWrongType()))
            .collect(Collectors.toList());
    }
    
    public List<WrongQuestion> getFrequentWrongQuestions(Long userId, Integer minCount) {
        return getWrongQuestions(userId).stream()
            .filter(wq -> wq.getWrongCount() >= minCount)
            .sorted((a, b) -> b.getWrongCount().compareTo(a.getWrongCount()))
            .collect(Collectors.toList());
    }
    
    public WrongQuestionStats getWrongQuestionStats(Long userId) {
        List<WrongQuestion> wrongQuestions = getWrongQuestions(userId);
        
        Map<String, Integer> wrongByStage = wrongQuestions.stream()
            .collect(Collectors.groupingBy(
                WrongQuestion::getStage,
                Collectors.summingInt(e -> 1)
            ));
        
        Map<String, Integer> wrongByType = wrongQuestions.stream()
            .collect(Collectors.groupingBy(
                WrongQuestion::getWrongType,
                Collectors.summingInt(e -> 1)
            ));
        
        List<WrongQuestion> frequentWrongQuestions = getFrequentWrongQuestions(userId, 2);
        
        return new WrongQuestionStats(
            wrongQuestions.size(),
            wrongByStage,
            wrongByType,
            frequentWrongQuestions
        );
    }
    
    public Map<String, Object> generateReviewPlan(Long userId) {
        List<WrongQuestion> wrongQuestions = getWrongQuestions(userId);
        
        Map<String, List<WrongQuestion>> groupedByStage = wrongQuestions.stream()
            .collect(Collectors.groupingBy(WrongQuestion::getStage));
        
        Map<String, Object> plan = new HashMap<>();
        plan.put("totalWrongQuestions", wrongQuestions.size());
        plan.put("stages", new ArrayList<>());
        
        List<Map<String, Object>> stages = new ArrayList<>();
        for (Map.Entry<String, List<WrongQuestion>> entry : groupedByStage.entrySet()) {
            Map<String, Object> stagePlan = new HashMap<>();
            stagePlan.put("stage", entry.getKey());
            stagePlan.put("questionCount", entry.getValue().size());
            stagePlan.put("priority", calculatePriority(entry.getValue()));
            stagePlan.put("recommendedDailyQuestions", Math.min(entry.getValue().size(), 5));
            stages.add(stagePlan);
        }
        
        stages.sort((a, b) -> ((Integer) b.get("priority")).compareTo((Integer) a.get("priority")));
        plan.put("stages", stages);
        
        return plan;
    }
    
    private Integer calculatePriority(List<WrongQuestion> questions) {
        int priority = 0;
        for (WrongQuestion q : questions) {
            priority += q.getWrongCount();
        }
        return priority;
    }
    
    private List<Map<String, Object>> parseWrongQuestions(String wrongQuestionsJson) {
        try {
            if (wrongQuestionsJson == null || wrongQuestionsJson.trim().isEmpty()) {
                return Collections.emptyList();
            }
            return objectMapper.readValue(wrongQuestionsJson, new TypeReference<List<Map<String, Object>>>() {});
        } catch (Exception e) {
            log.error("Error parsing wrong questions JSON: {}", e.getMessage());
            return Collections.emptyList();
        }
    }
    
    public List<Map<String, Object>> getWeakPoints(Long userId) {
        List<WrongQuestion> wrongQuestions = getWrongQuestions(userId);
        
        Map<String, Integer> wrongByType = wrongQuestions.stream()
            .collect(Collectors.groupingBy(
                WrongQuestion::getWrongType,
                Collectors.summingInt(e -> 1)
            ));
        
        return wrongByType.entrySet().stream()
            .sorted((a, b) -> b.getValue().compareTo(a.getValue()))
            .map(entry -> {
                Map<String, Object> weakPoint = new HashMap<>();
                weakPoint.put("type", entry.getKey());
                weakPoint.put("count", entry.getValue());
                weakPoint.put("percentage", (entry.getValue() * 100.0 / wrongQuestions.size()));
                weakPoint.put("suggestion", getSuggestionForType(entry.getKey()));
                return weakPoint;
            })
            .collect(Collectors.toList());
    }
    
    private String getSuggestionForType(String wrongType) {
        switch (wrongType) {
            case "PRONUNCIATION":
                return "建议多听标准发音，跟读练习";
            case "GRAMMAR":
                return "建议复习语法规则，多做语法练习";
            case "VOCABULARY":
                return "建议加强词汇记忆，使用单词卡片";
            case "LOGIC":
                return "建议理解句子含义，多做阅读理解";
            default:
                return "建议全面复习相关知识点";
        }
    }
}
