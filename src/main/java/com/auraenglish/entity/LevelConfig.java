package com.auraenglish.entity;

import jakarta.persistence.*;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.type.SqlTypes;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "level_configs")
public class LevelConfig {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "level_id")
    private Long levelId;
    
    @Column(name = "level_number", unique = true, nullable = false)
    private Integer levelNumber;
    
    @Column(name = "stage", nullable = false, length = 20)
    private String stage;
    
    @Column(name = "grade")
    private Integer grade;
    
    @Column(name = "theme", length = 50)
    private String theme;
    
    @Column(name = "title", nullable = false, length = 100)
    private String title;
    
    @Column(name = "description", columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "level_type", nullable = false, length = 30)
    private String levelType;
    
    @Column(name = "difficulty")
    private Integer difficulty = 1;
    
    @Column(name = "stamina_cost")
    private Integer staminaCost = 5;
    
    @Column(name = "pass_score", precision = 5, scale = 2)
    private BigDecimal passScore = new BigDecimal("60.00");
    
    @Column(name = "max_score", precision = 5, scale = 2)
    private BigDecimal maxScore = new BigDecimal("100.00");
    
    @Column(name = "experience_reward")
    private Integer experienceReward = 10;
    
    @Column(name = "coin_reward")
    private Integer coinReward = 5;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "game_config", columnDefinition = "jsonb")
    private String gameConfig;
    
    @Column(name = "prerequisites", columnDefinition = "INTEGER[]")
    private Integer[] prerequisites;
    
    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    public LevelConfig() {}
    
    public LevelConfig(Long levelId, Integer levelNumber, String stage, Integer grade,
                      String theme, String title, String description, String levelType,
                      Integer difficulty, Integer staminaCost, BigDecimal passScore,
                      BigDecimal maxScore, Integer experienceReward, Integer coinReward,
                      String gameConfig, Integer[] prerequisites, LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.levelId = levelId;
        this.levelNumber = levelNumber;
        this.stage = stage;
        this.grade = grade;
        this.theme = theme;
        this.title = title;
        this.description = description;
        this.levelType = levelType;
        this.difficulty = difficulty != null ? difficulty : 1;
        this.staminaCost = staminaCost != null ? staminaCost : 5;
        this.passScore = passScore != null ? passScore : new BigDecimal("60.00");
        this.maxScore = maxScore != null ? maxScore : new BigDecimal("100.00");
        this.experienceReward = experienceReward != null ? experienceReward : 10;
        this.coinReward = coinReward != null ? coinReward : 5;
        this.gameConfig = gameConfig;
        this.prerequisites = prerequisites;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }
    
    public static LevelConfigBuilder builder() {
        return new LevelConfigBuilder();
    }
    
    public static class LevelConfigBuilder {
        private Long levelId;
        private Integer levelNumber;
        private String stage;
        private Integer grade;
        private String theme;
        private String title;
        private String description;
        private String levelType;
        private Integer difficulty = 1;
        private Integer staminaCost = 5;
        private BigDecimal passScore = new BigDecimal("60.00");
        private BigDecimal maxScore = new BigDecimal("100.00");
        private Integer experienceReward = 10;
        private Integer coinReward = 5;
        private String gameConfig;
        private Integer[] prerequisites;
        private LocalDateTime createdAt;
        private LocalDateTime updatedAt;
        
        public LevelConfigBuilder levelId(Long levelId) {
            this.levelId = levelId;
            return this;
        }
        
        public LevelConfigBuilder levelNumber(Integer levelNumber) {
            this.levelNumber = levelNumber;
            return this;
        }
        
        public LevelConfigBuilder stage(String stage) {
            this.stage = stage;
            return this;
        }
        
        public LevelConfigBuilder grade(Integer grade) {
            this.grade = grade;
            return this;
        }
        
        public LevelConfigBuilder theme(String theme) {
            this.theme = theme;
            return this;
        }
        
        public LevelConfigBuilder title(String title) {
            this.title = title;
            return this;
        }
        
        public LevelConfigBuilder description(String description) {
            this.description = description;
            return this;
        }
        
        public LevelConfigBuilder levelType(String levelType) {
            this.levelType = levelType;
            return this;
        }
        
        public LevelConfigBuilder difficulty(Integer difficulty) {
            this.difficulty = difficulty;
            return this;
        }
        
        public LevelConfigBuilder staminaCost(Integer staminaCost) {
            this.staminaCost = staminaCost;
            return this;
        }
        
        public LevelConfigBuilder passScore(BigDecimal passScore) {
            this.passScore = passScore;
            return this;
        }
        
        public LevelConfigBuilder maxScore(BigDecimal maxScore) {
            this.maxScore = maxScore;
            return this;
        }
        
        public LevelConfigBuilder experienceReward(Integer experienceReward) {
            this.experienceReward = experienceReward;
            return this;
        }
        
        public LevelConfigBuilder coinReward(Integer coinReward) {
            this.coinReward = coinReward;
            return this;
        }
        
        public LevelConfigBuilder gameConfig(String gameConfig) {
            this.gameConfig = gameConfig;
            return this;
        }
        
        public LevelConfigBuilder prerequisites(Integer[] prerequisites) {
            this.prerequisites = prerequisites;
            return this;
        }
        
        public LevelConfigBuilder createdAt(LocalDateTime createdAt) {
            this.createdAt = createdAt;
            return this;
        }
        
        public LevelConfigBuilder updatedAt(LocalDateTime updatedAt) {
            this.updatedAt = updatedAt;
            return this;
        }
        
        public LevelConfig build() {
            return new LevelConfig(levelId, levelNumber, stage, grade, theme, title, description,
                                  levelType, difficulty, staminaCost, passScore, maxScore,
                                  experienceReward, coinReward, gameConfig, prerequisites, createdAt, updatedAt);
        }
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
    
    public String getStage() {
        return stage;
    }
    
    public void setStage(String stage) {
        this.stage = stage;
    }
    
    public Integer getGrade() {
        return grade;
    }
    
    public void setGrade(Integer grade) {
        this.grade = grade;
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
    
    public String getLevelType() {
        return levelType;
    }
    
    public void setLevelType(String levelType) {
        this.levelType = levelType;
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
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
    
    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
}
