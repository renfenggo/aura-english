package com.auraenglish.entity;

import jakarta.persistence.*;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.type.SqlTypes;

import java.time.LocalDateTime;

@Entity
@Table(name = "user_profiles")
public class UserProfile {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "profile_id")
    private Long profileId;
    
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", unique = true, nullable = false)
    private User user;
    
    @Column(name = "level")
    private Integer level = 1;
    
    @Column(name = "experience")
    private Long experience = 0L;
    
    @Column(name = "stamina")
    private Integer stamina = 100;
    
    @Column(name = "max_stamina")
    private Integer maxStamina = 100;
    
    @Column(name = "coin")
    private Integer coin = 0;
    
    @Column(name = "diamond")
    private Integer diamond = 0;
    
    @Column(name = "consecutive_days")
    private Integer consecutiveDays = 0;
    
    @Column(name = "total_study_time")
    private Integer totalStudyTime = 0;
    
    @Column(name = "total_questions")
    private Integer totalQuestions = 0;
    
    @Column(name = "correct_questions")
    private Integer correctQuestions = 0;
    
    @Column(name = "current_level_id")
    private Integer currentLevelId = 1;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "preferences", columnDefinition = "jsonb")
    private String preferences;
    
    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    public UserProfile() {
    }
    
    public UserProfile(Long profileId, User user, Integer level, Long experience, Integer stamina,
                      Integer maxStamina, Integer coin, Integer diamond, Integer consecutiveDays,
                      Integer totalStudyTime, Integer totalQuestions, Integer correctQuestions,
                      Integer currentLevelId, String preferences, LocalDateTime createdAt,
                      LocalDateTime updatedAt) {
        this.profileId = profileId;
        this.user = user;
        this.level = level;
        this.experience = experience;
        this.stamina = stamina;
        this.maxStamina = maxStamina;
        this.coin = coin;
        this.diamond = diamond;
        this.consecutiveDays = consecutiveDays;
        this.totalStudyTime = totalStudyTime;
        this.totalQuestions = totalQuestions;
        this.correctQuestions = correctQuestions;
        this.currentLevelId = currentLevelId;
        this.preferences = preferences;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }
    
    public static UserProfileBuilder builder() {
        return new UserProfileBuilder();
    }
    
    public Long getProfileId() {
        return profileId;
    }
    
    public void setProfileId(Long profileId) {
        this.profileId = profileId;
    }
    
    public User getUser() {
        return user;
    }
    
    public void setUser(User user) {
        this.user = user;
    }
    
    public Integer getLevel() {
        return level;
    }
    
    public void setLevel(Integer level) {
        this.level = level;
    }
    
    public Long getExperience() {
        return experience;
    }
    
    public void setExperience(Long experience) {
        this.experience = experience;
    }
    
    public Integer getStamina() {
        return stamina;
    }
    
    public void setStamina(Integer stamina) {
        this.stamina = stamina;
    }
    
    public Integer getMaxStamina() {
        return maxStamina;
    }
    
    public void setMaxStamina(Integer maxStamina) {
        this.maxStamina = maxStamina;
    }
    
    public Integer getCoin() {
        return coin;
    }
    
    public void setCoin(Integer coin) {
        this.coin = coin;
    }
    
    public Integer getDiamond() {
        return diamond;
    }
    
    public void setDiamond(Integer diamond) {
        this.diamond = diamond;
    }
    
    public Integer getConsecutiveDays() {
        return consecutiveDays;
    }
    
    public void setConsecutiveDays(Integer consecutiveDays) {
        this.consecutiveDays = consecutiveDays;
    }
    
    public Integer getTotalStudyTime() {
        return totalStudyTime;
    }
    
    public void setTotalStudyTime(Integer totalStudyTime) {
        this.totalStudyTime = totalStudyTime;
    }
    
    public Integer getTotalQuestions() {
        return totalQuestions;
    }
    
    public void setTotalQuestions(Integer totalQuestions) {
        this.totalQuestions = totalQuestions;
    }
    
    public Integer getCorrectQuestions() {
        return correctQuestions;
    }
    
    public void setCorrectQuestions(Integer correctQuestions) {
        this.correctQuestions = correctQuestions;
    }
    
    public Integer getCurrentLevelId() {
        return currentLevelId;
    }
    
    public void setCurrentLevelId(Integer currentLevelId) {
        this.currentLevelId = currentLevelId;
    }
    
    public String getPreferences() {
        return preferences;
    }
    
    public void setPreferences(String preferences) {
        this.preferences = preferences;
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
    
    public static class UserProfileBuilder {
        private Long profileId;
        private User user;
        private Integer level = 1;
        private Long experience = 0L;
        private Integer stamina = 100;
        private Integer maxStamina = 100;
        private Integer coin = 0;
        private Integer diamond = 0;
        private Integer consecutiveDays = 0;
        private Integer totalStudyTime = 0;
        private Integer totalQuestions = 0;
        private Integer correctQuestions = 0;
        private Integer currentLevelId = 1;
        private String preferences;
        private LocalDateTime createdAt;
        private LocalDateTime updatedAt;
        
        public UserProfileBuilder profileId(Long profileId) {
            this.profileId = profileId;
            return this;
        }
        
        public UserProfileBuilder user(User user) {
            this.user = user;
            return this;
        }
        
        public UserProfileBuilder level(Integer level) {
            this.level = level;
            return this;
        }
        
        public UserProfileBuilder experience(Long experience) {
            this.experience = experience;
            return this;
        }
        
        public UserProfileBuilder stamina(Integer stamina) {
            this.stamina = stamina;
            return this;
        }
        
        public UserProfileBuilder maxStamina(Integer maxStamina) {
            this.maxStamina = maxStamina;
            return this;
        }
        
        public UserProfileBuilder coin(Integer coin) {
            this.coin = coin;
            return this;
        }
        
        public UserProfileBuilder diamond(Integer diamond) {
            this.diamond = diamond;
            return this;
        }
        
        public UserProfileBuilder consecutiveDays(Integer consecutiveDays) {
            this.consecutiveDays = consecutiveDays;
            return this;
        }
        
        public UserProfileBuilder totalStudyTime(Integer totalStudyTime) {
            this.totalStudyTime = totalStudyTime;
            return this;
        }
        
        public UserProfileBuilder totalQuestions(Integer totalQuestions) {
            this.totalQuestions = totalQuestions;
            return this;
        }
        
        public UserProfileBuilder correctQuestions(Integer correctQuestions) {
            this.correctQuestions = correctQuestions;
            return this;
        }
        
        public UserProfileBuilder currentLevelId(Integer currentLevelId) {
            this.currentLevelId = currentLevelId;
            return this;
        }
        
        public UserProfileBuilder preferences(String preferences) {
            this.preferences = preferences;
            return this;
        }
        
        public UserProfileBuilder createdAt(LocalDateTime createdAt) {
            this.createdAt = createdAt;
            return this;
        }
        
        public UserProfileBuilder updatedAt(LocalDateTime updatedAt) {
            this.updatedAt = updatedAt;
            return this;
        }
        
        public UserProfile build() {
            return new UserProfile(profileId, user, level, experience, stamina, maxStamina,
                                  coin, diamond, consecutiveDays, totalStudyTime, totalQuestions,
                                  correctQuestions, currentLevelId, preferences, createdAt, updatedAt);
        }
    }
}
