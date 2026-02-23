package com.auraenglish.dto;

import java.util.List;

public class CompleteLevelRequest {
    
    private Long levelId;
    
    private List<AnswerRecord> answers;
    
    private Integer totalTime;
    
    public CompleteLevelRequest() {
    }
    
    public CompleteLevelRequest(Long levelId, List<AnswerRecord> answers, Integer totalTime) {
        this.levelId = levelId;
        this.answers = answers;
        this.totalTime = totalTime;
    }
    
    public Long getLevelId() {
        return levelId;
    }
    
    public void setLevelId(Long levelId) {
        this.levelId = levelId;
    }
    
    public List<AnswerRecord> getAnswers() {
        return answers;
    }
    
    public void setAnswers(List<AnswerRecord> answers) {
        this.answers = answers;
    }
    
    public Integer getTotalTime() {
        return totalTime;
    }
    
    public void setTotalTime(Integer totalTime) {
        this.totalTime = totalTime;
    }
    
    public static class AnswerRecord {
        private Long questionId;
        private String userAnswer;
        private Integer timeSpent;
        private Boolean isCorrect;
        
        public AnswerRecord() {
        }
        
        public AnswerRecord(Long questionId, String userAnswer, Integer timeSpent, Boolean isCorrect) {
            this.questionId = questionId;
            this.userAnswer = userAnswer;
            this.timeSpent = timeSpent;
            this.isCorrect = isCorrect;
        }
        
        public Long getQuestionId() {
            return questionId;
        }
        
        public void setQuestionId(Long questionId) {
            this.questionId = questionId;
        }
        
        public String getUserAnswer() {
            return userAnswer;
        }
        
        public void setUserAnswer(String userAnswer) {
            this.userAnswer = userAnswer;
        }
        
        public Integer getTimeSpent() {
            return timeSpent;
        }
        
        public void setTimeSpent(Integer timeSpent) {
            this.timeSpent = timeSpent;
        }
        
        public Boolean getIsCorrect() {
            return isCorrect;
        }
        
        public void setIsCorrect(Boolean isCorrect) {
            this.isCorrect = isCorrect;
        }
    }
}
