package com.auraenglish.dto;

import jakarta.validation.constraints.NotBlank;
import java.math.BigDecimal;

public class LevelUpdateDTO {
    
    private String theme;
    
    @NotBlank(message = "关卡标题不能为空")
    private String title;
    
    private String description;
    
    private Integer difficulty;
    
    private Integer staminaCost;
    
    private BigDecimal passScore;
    
    private BigDecimal maxScore;
    
    private Integer experienceReward;
    
    private Integer coinReward;
    
    private String gameConfig;
    
    private Integer[] prerequisites;
    
    public LevelUpdateDTO() {
    }
    
    public LevelUpdateDTO(String theme, String title, String description, Integer difficulty,
                         Integer staminaCost, BigDecimal passScore, BigDecimal maxScore,
                         Integer experienceReward, Integer coinReward, String gameConfig,
                         Integer[] prerequisites) {
        this.theme = theme;
        this.title = title;
        this.description = description;
        this.difficulty = difficulty;
        this.staminaCost = staminaCost;
        this.passScore = passScore;
        this.maxScore = maxScore;
        this.experienceReward = experienceReward;
        this.coinReward = coinReward;
        this.gameConfig = gameConfig;
        this.prerequisites = prerequisites;
    }
    
    public String getTheme() {
        return theme;
    }
    
    public void setTheme(String theme) {
        this.theme = theme;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public Integer getDifficulty() {
        return difficulty;
    }
    
    public void setDifficulty(Integer difficulty) {
        this.difficulty = difficulty;
    }
    
    public Integer getStaminaCost() {
        return staminaCost;
    }
    
    public void setStaminaCost(Integer staminaCost) {
        this.staminaCost = staminaCost;
    }
    
    public BigDecimal getPassScore() {
        return passScore;
    }
    
    public void setPassScore(BigDecimal passScore) {
        this.passScore = passScore;
    }
    
    public BigDecimal getMaxScore() {
        return maxScore;
    }
    
    public void setMaxScore(BigDecimal maxScore) {
        this.maxScore = maxScore;
    }
    
    public Integer getExperienceReward() {
        return experienceReward;
    }
    
    public void setExperienceReward(Integer experienceReward) {
        this.experienceReward = experienceReward;
    }
    
    public Integer getCoinReward() {
        return coinReward;
    }
    
    public void setCoinReward(Integer coinReward) {
        this.coinReward = coinReward;
    }
    
    public String getGameConfig() {
        return gameConfig;
    }
    
    public void setGameConfig(String gameConfig) {
        this.gameConfig = gameConfig;
    }
    
    public Integer[] getPrerequisites() {
        return prerequisites;
    }
    
    public void setPrerequisites(Integer[] prerequisites) {
        this.prerequisites = prerequisites;
    }
}
