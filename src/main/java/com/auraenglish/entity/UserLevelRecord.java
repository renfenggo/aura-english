package com.auraenglish.entity;

import jakarta.persistence.*;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.annotations.CreationTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "user_level_records", uniqueConstraints = {
    @UniqueConstraint(columnNames = {"user_id", "level_id"})
})
public class UserLevelRecord {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "record_id")
    private Long recordId;
    
    @Column(name = "user_id", nullable = false)
    private Long userId;
    
    @Column(name = "level_id", nullable = false)
    private Long levelId;
    
    @Column(name = "status", length = 20)
    private String status = "LOCKED";
    
    @Column(name = "attempts")
    private Integer attempts = 0;
    
    @Column(name = "best_score", precision = 5, scale = 2)
    private BigDecimal bestScore;
    
    @Column(name = "best_time")
    private Integer bestTime;
    
    @Column(name = "stars")
    private Integer stars = 0;
    
    @Column(name = "first_pass_at")
    private LocalDateTime firstPassAt;
    
    @Column(name = "last_play_at")
    private LocalDateTime lastPlayAt;
    
    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    public UserLevelRecord() {}
    
    public UserLevelRecord(Long recordId, Long userId, Long levelId, String status,
                          Integer attempts, BigDecimal bestScore, Integer bestTime,
                          Integer stars, LocalDateTime firstPassAt, LocalDateTime lastPlayAt,
                          LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.recordId = recordId;
        this.userId = userId;
        this.levelId = levelId;
        this.status = status != null ? status : "LOCKED";
        this.attempts = attempts != null ? attempts : 0;
        this.bestScore = bestScore;
        this.bestTime = bestTime;
        this.stars = stars != null ? stars : 0;
        this.firstPassAt = firstPassAt;
        this.lastPlayAt = lastPlayAt;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }
    
    public static UserLevelRecordBuilder builder() {
        return new UserLevelRecordBuilder();
    }
    
    public static class UserLevelRecordBuilder {
        private Long recordId;
        private Long userId;
        private Long levelId;
        private String status = "LOCKED";
        private Integer attempts = 0;
        private BigDecimal bestScore;
        private Integer bestTime;
        private Integer stars = 0;
        private LocalDateTime firstPassAt;
        private LocalDateTime lastPlayAt;
        private LocalDateTime createdAt;
        private LocalDateTime updatedAt;
        
        public UserLevelRecordBuilder recordId(Long recordId) {
            this.recordId = recordId;
            return this;
        }
        
        public UserLevelRecordBuilder userId(Long userId) {
            this.userId = userId;
            return this;
        }
        
        public UserLevelRecordBuilder levelId(Long levelId) {
            this.levelId = levelId;
            return this;
        }
        
        public UserLevelRecordBuilder status(String status) {
            this.status = status;
            return this;
        }
        
        public UserLevelRecordBuilder attempts(Integer attempts) {
            this.attempts = attempts;
            return this;
        }
        
        public UserLevelRecordBuilder bestScore(BigDecimal bestScore) {
            this.bestScore = bestScore;
            return this;
        }
        
        public UserLevelRecordBuilder bestTime(Integer bestTime) {
            this.bestTime = bestTime;
            return this;
        }
        
        public UserLevelRecordBuilder stars(Integer stars) {
            this.stars = stars;
            return this;
        }
        
        public UserLevelRecordBuilder firstPassAt(LocalDateTime firstPassAt) {
            this.firstPassAt = firstPassAt;
            return this;
        }
        
        public UserLevelRecordBuilder lastPlayAt(LocalDateTime lastPlayAt) {
            this.lastPlayAt = lastPlayAt;
            return this;
        }
        
        public UserLevelRecordBuilder createdAt(LocalDateTime createdAt) {
            this.createdAt = createdAt;
            return this;
        }
        
        public UserLevelRecordBuilder updatedAt(LocalDateTime updatedAt) {
            this.updatedAt = updatedAt;
            return this;
        }
        
        public UserLevelRecord build() {
            return new UserLevelRecord(recordId, userId, levelId, status, attempts, bestScore,
                                      bestTime, stars, firstPassAt, lastPlayAt, createdAt, updatedAt);
        }
    }
    
    public Long getRecordId() {
        return recordId;
    }
    
    public void setRecordId(Long recordId) {
        this.recordId = recordId;
    }
    
    public Long getUserId() {
        return userId;
    }
    
    public void setUserId(Long userId) {
        this.userId = userId;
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
    
    public Integer getAttempts() {
        return attempts;
    }
    
    public void setAttempts(Integer attempts) {
        this.attempts = attempts;
    }
    
    public BigDecimal getBestScore() {
        return bestScore;
    }
    
    public void setBestScore(BigDecimal bestScore) {
        this.bestScore = bestScore;
    }
    
    public Integer getBestTime() {
        return bestTime;
    }
    
    public void setBestTime(Integer bestTime) {
        this.bestTime = bestTime;
    }
    
    public Integer getStars() {
        return stars;
    }
    
    public void setStars(Integer stars) {
        this.stars = stars;
    }
    
    public LocalDateTime getFirstPassAt() {
        return firstPassAt;
    }
    
    public void setFirstPassAt(LocalDateTime firstPassAt) {
        this.firstPassAt = firstPassAt;
    }
    
    public LocalDateTime getLastPlayAt() {
        return lastPlayAt;
    }
    
    public void setLastPlayAt(LocalDateTime lastPlayAt) {
        this.lastPlayAt = lastPlayAt;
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
