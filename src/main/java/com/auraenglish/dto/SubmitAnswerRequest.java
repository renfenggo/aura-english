package com.auraenglish.dto;

import java.util.List;

public class SubmitAnswerRequest {
    
    private Long levelId;
    
    private Long questionId;
    
    private String userAnswer;
    
    private Integer timeSpent;
    
    public SubmitAnswerRequest() {
    }
    
    public SubmitAnswerRequest(Long levelId, Long questionId, String userAnswer, Integer timeSpent) {
        this.levelId = levelId;
        this.questionId = questionId;
        this.userAnswer = userAnswer;
        this.timeSpent = timeSpent;
    }
    
    public Long getLevelId() {
        return levelId;
    }
    
    public void setLevelId(Long levelId) {
        this.levelId = levelId;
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
}
