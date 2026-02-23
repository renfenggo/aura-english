package com.auraenglish.dto;

import jakarta.validation.constraints.DecimalMax;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotNull;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

public class LevelCompleteRequestDTO {
    
    @NotNull(message = "得分不能为空")
    @DecimalMin(value = "0.0", message = "得分不能小于0")
    @DecimalMax(value = "100.0", message = "得分不能大于100")
    private BigDecimal score;
    
    @NotNull(message = "正确题数不能为空")
    private Integer correctCount;
    
    @NotNull(message = "总题数不能为空")
    private Integer totalQuestions;
    
    private Integer maxCombo;
    
    private Integer timeSpent;
    
    private Long sessionId;
    
    private Integer totalTime;
    
    private List<Map<String, Object>> answers;
    
    public LevelCompleteRequestDTO() {
    }
    
    public LevelCompleteRequestDTO(BigDecimal score, Integer correctCount, Integer totalQuestions,
                                  Integer maxCombo, Integer timeSpent, Long sessionId,
                                  Integer totalTime, List<Map<String, Object>> answers) {
        this.score = score;
        this.correctCount = correctCount;
        this.totalQuestions = totalQuestions;
        this.maxCombo = maxCombo;
        this.timeSpent = timeSpent;
        this.sessionId = sessionId;
        this.totalTime = totalTime;
        this.answers = answers;
    }
    
    public BigDecimal getScore() {
        return score;
    }
    
    public void setScore(BigDecimal score) {
        this.score = score;
    }
    
    public Integer getCorrectCount() {
        return correctCount;
    }
    
    public void setCorrectCount(Integer correctCount) {
        this.correctCount = correctCount;
    }
    
    public Integer getTotalQuestions() {
        return totalQuestions;
    }
    
    public void setTotalQuestions(Integer totalQuestions) {
        this.totalQuestions = totalQuestions;
    }
    
    public Integer getMaxCombo() {
        return maxCombo;
    }
    
    public void setMaxCombo(Integer maxCombo) {
        this.maxCombo = maxCombo;
    }
    
    public Integer getTimeSpent() {
        return timeSpent;
    }
    
    public void setTimeSpent(Integer timeSpent) {
        this.timeSpent = timeSpent;
    }
    
    public Long getSessionId() {
        return sessionId;
    }
    
    public void setSessionId(Long sessionId) {
        this.sessionId = sessionId;
    }
    
    public Integer getTotalTime() {
        return totalTime;
    }
    
    public void setTotalTime(Integer totalTime) {
        this.totalTime = totalTime;
    }
    
    public List<Map<String, Object>> getAnswers() {
        return answers;
    }
    
    public void setAnswers(List<Map<String, Object>> answers) {
        this.answers = answers;
    }
}
