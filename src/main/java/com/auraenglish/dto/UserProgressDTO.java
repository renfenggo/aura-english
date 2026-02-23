package com.auraenglish.dto;

import java.util.List;
import java.util.Map;

public class UserProgressDTO {
    
    private Long userId;
    
    private Integer userLevel;
    
    private Integer totalExperience;
    
    private Integer currentStamina;
    
    private Integer maxStamina;
    
    private Integer totalWords;
    
    private Integer masteredWords;
    
    private Integer reviewWords;
    
    private Integer totalStars;
    
    private Integer completedLevels;
    
    private Integer totalLevels;
    
    private List<LevelProgress> levelProgressList;
    
    private Map<String, Integer> stageProgress;
    
    public UserProgressDTO() {
    }
    
    public UserProgressDTO(Long userId, Integer userLevel, Integer totalExperience, Integer currentStamina,
                          Integer maxStamina, Integer totalWords, Integer masteredWords, Integer reviewWords,
                          Integer totalStars, Integer completedLevels, Integer totalLevels,
                          List<LevelProgress> levelProgressList, Map<String, Integer> stageProgress) {
        this.userId = userId;
        this.userLevel = userLevel;
        this.totalExperience = totalExperience;
        this.currentStamina = currentStamina;
        this.maxStamina = maxStamina;
        this.totalWords = totalWords;
        this.masteredWords = masteredWords;
        this.reviewWords = reviewWords;
        this.totalStars = totalStars;
        this.completedLevels = completedLevels;
        this.totalLevels = totalLevels;
        this.levelProgressList = levelProgressList;
        this.stageProgress = stageProgress;
    }
    
    public static UserProgressDTOBuilder builder() {
        return new UserProgressDTOBuilder();
    }
    
    public Long getUserId() {
        return userId;
    }
    
    public void setUserId(Long userId) {
        this.userId = userId;
    }
    
    public Integer getUserLevel() {
        return userLevel;
    }
    
    public void setUserLevel(Integer userLevel) {
        this.userLevel = userLevel;
    }
    
    public Integer getTotalExperience() {
        return totalExperience;
    }
    
    public void setTotalExperience(Integer totalExperience) {
        this.totalExperience = totalExperience;
    }
    
    public Integer getCurrentStamina() {
        return currentStamina;
    }
    
    public void setCurrentStamina(Integer currentStamina) {
        this.currentStamina = currentStamina;
    }
    
    public Integer getMaxStamina() {
        return maxStamina;
    }
    
    public void setMaxStamina(Integer maxStamina) {
        this.maxStamina = maxStamina;
    }
    
    public Integer getTotalWords() {
        return totalWords;
    }
    
    public void setTotalWords(Integer totalWords) {
        this.totalWords = totalWords;
    }
    
    public Integer getMasteredWords() {
        return masteredWords;
    }
    
    public void setMasteredWords(Integer masteredWords) {
        this.masteredWords = masteredWords;
    }
    
    public Integer getReviewWords() {
        return reviewWords;
    }
    
    public void setReviewWords(Integer reviewWords) {
        this.reviewWords = reviewWords;
    }
    
    public Integer getTotalStars() {
        return totalStars;
    }
    
    public void setTotalStars(Integer totalStars) {
        this.totalStars = totalStars;
    }
    
    public Integer getCompletedLevels() {
        return completedLevels;
    }
    
    public void setCompletedLevels(Integer completedLevels) {
        this.completedLevels = completedLevels;
    }
    
    public Integer getTotalLevels() {
        return totalLevels;
    }
    
    public void setTotalLevels(Integer totalLevels) {
        this.totalLevels = totalLevels;
    }
    
    public List<LevelProgress> getLevelProgressList() {
        return levelProgressList;
    }
    
    public void setLevelProgressList(List<LevelProgress> levelProgressList) {
        this.levelProgressList = levelProgressList;
    }
    
    public Map<String, Integer> getStageProgress() {
        return stageProgress;
    }
    
    public void setStageProgress(Map<String, Integer> stageProgress) {
        this.stageProgress = stageProgress;
    }
    
    public static class LevelProgress {
        private Long levelId;
        private Integer levelNumber;
        private String title;
        private String stage;
        private String status;
        private Integer stars;
        private Integer bestScore;
        private Boolean unlocked;
        
        public LevelProgress() {
        }
        
        public LevelProgress(Long levelId, Integer levelNumber, String title, String stage,
                           String status, Integer stars, Integer bestScore, Boolean unlocked) {
            this.levelId = levelId;
            this.levelNumber = levelNumber;
            this.title = title;
            this.stage = stage;
            this.status = status;
            this.stars = stars;
            this.bestScore = bestScore;
            this.unlocked = unlocked;
        }
        
        public Long getLevelId() {
            return levelId;
        }
        
        public void setLevelId(Long levelId) {
            this.levelId = levelId;
        }
        
        public Integer getLevelNumber() {
            return levelNumber;
        }
        
        public void setLevelNumber(Integer levelNumber) {
            this.levelNumber = levelNumber;
        }
        
        public String getTitle() {
            return title;
        }
        
        public void setTitle(String title) {
            this.title = title;
        }
        
        public String getStage() {
            return stage;
        }
        
        public void setStage(String stage) {
            this.stage = stage;
        }
        
        public String getStatus() {
            return status;
        }
        
        public void setStatus(String status) {
            this.status = status;
        }
        
        public Integer getStars() {
            return stars;
        }
        
        public void setStars(Integer stars) {
            this.stars = stars;
        }
        
        public Integer getBestScore() {
            return bestScore;
        }
        
        public void setBestScore(Integer bestScore) {
            this.bestScore = bestScore;
        }
        
        public Boolean getUnlocked() {
            return unlocked;
        }
        
        public void setUnlocked(Boolean unlocked) {
            this.unlocked = unlocked;
        }
    }
    
    public static class UserProgressDTOBuilder {
        private Long userId;
        private Integer userLevel;
        private Integer totalExperience;
        private Integer currentStamina;
        private Integer maxStamina;
        private Integer totalWords;
        private Integer masteredWords;
        private Integer reviewWords;
        private Integer totalStars;
        private Integer completedLevels;
        private Integer totalLevels;
        private List<LevelProgress> levelProgressList;
        private Map<String, Integer> stageProgress;
        
        public UserProgressDTOBuilder() {
        }
        
        public UserProgressDTOBuilder userId(Long userId) {
            this.userId = userId;
            return this;
        }
        
        public UserProgressDTOBuilder userLevel(Integer userLevel) {
            this.userLevel = userLevel;
            return this;
        }
        
        public UserProgressDTOBuilder totalExperience(Integer totalExperience) {
            this.totalExperience = totalExperience;
            return this;
        }
        
        public UserProgressDTOBuilder currentStamina(Integer currentStamina) {
            this.currentStamina = currentStamina;
            return this;
        }
        
        public UserProgressDTOBuilder maxStamina(Integer maxStamina) {
            this.maxStamina = maxStamina;
            return this;
        }
        
        public UserProgressDTOBuilder totalWords(Integer totalWords) {
            this.totalWords = totalWords;
            return this;
        }
        
        public UserProgressDTOBuilder masteredWords(Integer masteredWords) {
            this.masteredWords = masteredWords;
            return this;
        }
        
        public UserProgressDTOBuilder reviewWords(Integer reviewWords) {
            this.reviewWords = reviewWords;
            return this;
        }
        
        public UserProgressDTOBuilder totalStars(Integer totalStars) {
            this.totalStars = totalStars;
            return this;
        }
        
        public UserProgressDTOBuilder completedLevels(Integer completedLevels) {
            this.completedLevels = completedLevels;
            return this;
        }
        
        public UserProgressDTOBuilder totalLevels(Integer totalLevels) {
            this.totalLevels = totalLevels;
            return this;
        }
        
        public UserProgressDTOBuilder levelProgressList(List<LevelProgress> levelProgressList) {
            this.levelProgressList = levelProgressList;
            return this;
        }
        
        public UserProgressDTOBuilder stageProgress(Map<String, Integer> stageProgress) {
            this.stageProgress = stageProgress;
            return this;
        }
        
        public UserProgressDTOBuilder passedLevels(Integer passedLevels) {
            this.completedLevels = passedLevels;
            return this;
        }
        
        public UserProgressDTOBuilder completionRate(Double completionRate) {
            return this;
        }
        
        public UserProgressDTO build() {
            return new UserProgressDTO(userId, userLevel, totalExperience, currentStamina, maxStamina,
                totalWords, masteredWords, reviewWords, totalStars, completedLevels, totalLevels,
                levelProgressList, stageProgress);
        }
    }
}
