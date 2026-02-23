package com.auraenglish.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class LevelCompleteDTO {
    
    private Long recordId;
    
    private Long levelId;
    
    private String status;
    
    private BigDecimal score;
    
    private Integer stars;
    
    private Integer correctCount;
    
    private Integer totalQuestions;
    
    private Integer maxCombo;
    
    private Integer timeSpent;
    
    private Integer experienceGained;
    
    private Integer coinsGained;
    
    private Integer diamondsGained;
    
    private Boolean newRecord;
    
    private LocalDateTime completedAt;
    
    private Integer userLevel;
    
    private Integer userExperience;
    
    private Integer userStamina;
    
    private Integer userCoins;
    
    private Integer userDiamonds;
    
    public LevelCompleteDTO() {
    }
    
    public LevelCompleteDTO(Long recordId, Long levelId, String status, BigDecimal score, Integer stars,
                           Integer correctCount, Integer totalQuestions, Integer maxCombo, Integer timeSpent,
                           Integer experienceGained, Integer coinsGained, Integer diamondsGained,
                           Boolean newRecord, LocalDateTime completedAt, Integer userLevel,
                           Integer userExperience, Integer userStamina, Integer userCoins, Integer userDiamonds) {
        this.recordId = recordId;
        this.levelId = levelId;
        this.status = status;
        this.score = score;
        this.stars = stars;
        this.correctCount = correctCount;
        this.totalQuestions = totalQuestions;
        this.maxCombo = maxCombo;
        this.timeSpent = timeSpent;
        this.experienceGained = experienceGained;
        this.coinsGained = coinsGained;
        this.diamondsGained = diamondsGained;
        this.newRecord = newRecord;
        this.completedAt = completedAt;
        this.userLevel = userLevel;
        this.userExperience = userExperience;
        this.userStamina = userStamina;
        this.userCoins = userCoins;
        this.userDiamonds = userDiamonds;
    }
    
    public static LevelCompleteDTOBuilder builder() {
        return new LevelCompleteDTOBuilder();
    }
    
    public Long getRecordId() {
        return recordId;
    }
    
    public void setRecordId(Long recordId) {
        this.recordId = recordId;
    }
    
    public Long getLevelId() {
        return levelId;
    }
    
    public void setLevelId(Long levelId) {
        this.levelId = levelId;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public BigDecimal getScore() {
        return score;
    }
    
    public void setScore(BigDecimal score) {
        this.score = score;
    }
    
    public Integer getStars() {
        return stars;
    }
    
    public void setStars(Integer stars) {
        this.stars = stars;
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
    
    public Integer getExperienceGained() {
        return experienceGained;
    }
    
    public void setExperienceGained(Integer experienceGained) {
        this.experienceGained = experienceGained;
    }
    
    public Integer getCoinsGained() {
        return coinsGained;
    }
    
    public void setCoinsGained(Integer coinsGained) {
        this.coinsGained = coinsGained;
    }
    
    public Integer getDiamondsGained() {
        return diamondsGained;
    }
    
    public void setDiamondsGained(Integer diamondsGained) {
        this.diamondsGained = diamondsGained;
    }
    
    public Boolean getNewRecord() {
        return newRecord;
    }
    
    public void setNewRecord(Boolean newRecord) {
        this.newRecord = newRecord;
    }
    
    public LocalDateTime getCompletedAt() {
        return completedAt;
    }
    
    public void setCompletedAt(LocalDateTime completedAt) {
        this.completedAt = completedAt;
    }
    
    public Integer getUserLevel() {
        return userLevel;
    }
    
    public void setUserLevel(Integer userLevel) {
        this.userLevel = userLevel;
    }
    
    public Integer getUserExperience() {
        return userExperience;
    }
    
    public void setUserExperience(Integer userExperience) {
        this.userExperience = userExperience;
    }
    
    public Integer getUserStamina() {
        return userStamina;
    }
    
    public void setUserStamina(Integer userStamina) {
        this.userStamina = userStamina;
    }
    
    public Integer getUserCoins() {
        return userCoins;
    }
    
    public void setUserCoins(Integer userCoins) {
        this.userCoins = userCoins;
    }
    
    public Integer getUserDiamonds() {
        return userDiamonds;
    }
    
    public void setUserDiamonds(Integer userDiamonds) {
        this.userDiamonds = userDiamonds;
    }
    
    public static class LevelCompleteDTOBuilder {
        private Long recordId;
        private Long levelId;
        private String status;
        private BigDecimal score;
        private Integer stars;
        private Integer correctCount;
        private Integer totalQuestions;
        private Integer maxCombo;
        private Integer timeSpent;
        private Integer experienceGained;
        private Integer coinsGained;
        private Integer diamondsGained;
        private Boolean newRecord;
        private LocalDateTime completedAt;
        private Integer userLevel;
        private Integer userExperience;
        private Integer userStamina;
        private Integer userCoins;
        private Integer userDiamonds;
        
        public LevelCompleteDTOBuilder() {
        }
        
        public LevelCompleteDTOBuilder recordId(Long recordId) {
            this.recordId = recordId;
            return this;
        }
        
        public LevelCompleteDTOBuilder levelId(Long levelId) {
            this.levelId = levelId;
            return this;
        }
        
        public LevelCompleteDTOBuilder status(String status) {
            this.status = status;
            return this;
        }
        
        public LevelCompleteDTOBuilder score(BigDecimal score) {
            this.score = score;
            return this;
        }
        
        public LevelCompleteDTOBuilder stars(Integer stars) {
            this.stars = stars;
            return this;
        }
        
        public LevelCompleteDTOBuilder correctCount(Integer correctCount) {
            this.correctCount = correctCount;
            return this;
        }
        
        public LevelCompleteDTOBuilder totalQuestions(Integer totalQuestions) {
            this.totalQuestions = totalQuestions;
            return this;
        }
        
        public LevelCompleteDTOBuilder maxCombo(Integer maxCombo) {
            this.maxCombo = maxCombo;
            return this;
        }
        
        public LevelCompleteDTOBuilder timeSpent(Integer timeSpent) {
            this.timeSpent = timeSpent;
            return this;
        }
        
        public LevelCompleteDTOBuilder experienceGained(Integer experienceGained) {
            this.experienceGained = experienceGained;
            return this;
        }
        
        public LevelCompleteDTOBuilder coinsGained(Integer coinsGained) {
            this.coinsGained = coinsGained;
            return this;
        }
        
        public LevelCompleteDTOBuilder diamondsGained(Integer diamondsGained) {
            this.diamondsGained = diamondsGained;
            return this;
        }
        
        public LevelCompleteDTOBuilder newRecord(Boolean newRecord) {
            this.newRecord = newRecord;
            return this;
        }
        
        public LevelCompleteDTOBuilder completedAt(LocalDateTime completedAt) {
            this.completedAt = completedAt;
            return this;
        }
        
        public LevelCompleteDTOBuilder userLevel(Integer userLevel) {
            this.userLevel = userLevel;
            return this;
        }
        
        public LevelCompleteDTOBuilder userExperience(Integer userExperience) {
            this.userExperience = userExperience;
            return this;
        }
        
        public LevelCompleteDTOBuilder userStamina(Integer userStamina) {
            this.userStamina = userStamina;
            return this;
        }
        
        public LevelCompleteDTOBuilder userCoins(Integer userCoins) {
            this.userCoins = userCoins;
            return this;
        }
        
        public LevelCompleteDTOBuilder userDiamonds(Integer userDiamonds) {
            this.userDiamonds = userDiamonds;
            return this;
        }
        
        public LevelCompleteDTOBuilder isFirstPass(Boolean isFirstPass) {
            this.newRecord = isFirstPass;
            return this;
        }
        
        public LevelCompleteDTOBuilder coinReward(Integer coinReward) {
            this.coinsGained = coinReward;
            return this;
        }
        
        public LevelCompleteDTOBuilder expReward(Integer expReward) {
            this.experienceGained = expReward;
            return this;
        }
        
        public LevelCompleteDTO build() {
            return new LevelCompleteDTO(recordId, levelId, status, score, stars, correctCount,
                totalQuestions, maxCombo, timeSpent, experienceGained, coinsGained, diamondsGained,
                newRecord, completedAt, userLevel, userExperience, userStamina, userCoins, userDiamonds);
        }
    }
}
