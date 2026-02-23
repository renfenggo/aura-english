package com.auraenglish.dto;

import jakarta.validation.constraints.NotBlank;

public class AnswerSubmitDTO {
    
    @NotBlank(message = "答案不能为空")
    private String answer;
    
    private Long sessionId;
    
    private Integer timeSpent;
    
    public AnswerSubmitDTO() {
    }
    
    public AnswerSubmitDTO(String answer, Long sessionId, Integer timeSpent) {
        this.answer = answer;
        this.sessionId = sessionId;
        this.timeSpent = timeSpent;
    }
    
    public String getAnswer() {
        return answer;
    }
    
    public void setAnswer(String answer) {
        this.answer = answer;
    }
    
    public Long getSessionId() {
        return sessionId;
    }
    
    public void setSessionId(Long sessionId) {
        this.sessionId = sessionId;
    }
    
    public Integer getTimeSpent() {
        return timeSpent;
    }
    
    public void setTimeSpent(Integer timeSpent) {
        this.timeSpent = timeSpent;
    }
}
