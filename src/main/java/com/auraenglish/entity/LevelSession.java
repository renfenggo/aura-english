package com.auraenglish.entity;

import jakarta.persistence.*;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.type.SqlTypes;

import java.time.LocalDateTime;

@Entity
@Table(name = "level_sessions")
public class LevelSession {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "session_id")
    private Long sessionId;
    
    @Column(name = "user_id", nullable = false)
    private Long userId;
    
    @Column(name = "level_id", nullable = false)
    private Long levelId;
    
    @Column(name = "stage")
    private String stage;
    
    @Column(name = "session_status")
    private String sessionStatus = "IN_PROGRESS";
    
    @Column(name = "start_time")
    private LocalDateTime startTime;
    
    @Column(name = "end_time")
    private LocalDateTime endTime;
    
    @Column(name = "duration_seconds")
    private Integer durationSeconds;
    
    @Column(name = "total_questions")
    private Integer totalQuestions = 0;
    
    @Column(name = "correct_answers")
    private Integer correctAnswers = 0;
    
    @Column(name = "wrong_answers")
    private Integer wrongAnswers = 0;
    
    @Column(name = "score")
    private Double score = 0.0;
    
    @Column(name = "stars")
    private Integer stars = 0;
    
    @Column(name = "is_passed")
    private Boolean isPassed = false;
    
    @Column(name = "attempts")
    private Integer attempts = 1;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "answer_records", columnDefinition = "jsonb")
    private String answerRecords;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "wrong_questions", columnDefinition = "jsonb")
    private String wrongQuestions;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "performance_metrics", columnDefinition = "jsonb")
    private String performanceMetrics;
    
    @Column(name = "pronunciation_score")
    private Double pronunciationScore;
    
    @Column(name = "grammar_score")
    private Double grammarScore;
    
    @Column(name = "logic_score")
    private Double logicScore;
    
    @Column(name = "ai_feedback")
    private String aiFeedback;
    
    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    public LevelSession() {
    }
    
    public LevelSession(Long sessionId, Long userId, Long levelId, String stage, String sessionStatus,
                       LocalDateTime startTime, LocalDateTime endTime, Integer durationSeconds,
                       Integer totalQuestions, Integer correctAnswers, Integer wrongAnswers,
                       Double score, Integer stars, Boolean isPassed, Integer attempts,
                       String answerRecords, String wrongQuestions, String performanceMetrics,
                       Double pronunciationScore, Double grammarScore, Double logicScore,
                       String aiFeedback, LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.sessionId = sessionId;
        this.userId = userId;
        this.levelId = levelId;
        this.stage = stage;
        this.sessionStatus = sessionStatus;
        this.startTime = startTime;
        this.endTime = endTime;
        this.durationSeconds = durationSeconds;
        this.totalQuestions = totalQuestions;
        this.correctAnswers = correctAnswers;
        this.wrongAnswers = wrongAnswers;
        this.score = score;
        this.stars = stars;
        this.isPassed = isPassed;
        this.attempts = attempts;
        this.answerRecords = answerRecords;
        this.wrongQuestions = wrongQuestions;
        this.performanceMetrics = performanceMetrics;
        this.pronunciationScore = pronunciationScore;
        this.grammarScore = grammarScore;
        this.logicScore = logicScore;
        this.aiFeedback = aiFeedback;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }
    
    public static LevelSessionBuilder builder() {
        return new LevelSessionBuilder();
    }
    
    public Long getSessionId() {
        return sessionId;
    }
    
    public void setSessionId(Long sessionId) {
        this.sessionId = sessionId;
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
    
    public String getStage() {
        return stage;
    }
    
    public void setStage(String stage) {
        this.stage = stage;
    }
    
    public String getSessionStatus() {
        return sessionStatus;
    }
    
    public void setSessionStatus(String sessionStatus) {
        this.sessionStatus = sessionStatus;
    }
    
    public LocalDateTime getStartTime() {
        return startTime;
    }
    
    public void setStartTime(LocalDateTime startTime) {
        this.startTime = startTime;
    }
    
    public LocalDateTime getEndTime() {
        return endTime;
    }
    
    public void setEndTime(LocalDateTime endTime) {
        this.endTime = endTime;
    }
    
    public Integer getDurationSeconds() {
        return durationSeconds;
    }
    
    public void setDurationSeconds(Integer durationSeconds) {
        this.durationSeconds = durationSeconds;
    }
    
    public Integer getTotalQuestions() {
        return totalQuestions;
    }
    
    public void setTotalQuestions(Integer totalQuestions) {
        this.totalQuestions = totalQuestions;
    }
    
    public Integer getCorrectAnswers() {
        return correctAnswers;
    }
    
    public void setCorrectAnswers(Integer correctAnswers) {
        this.correctAnswers = correctAnswers;
    }
    
    public Integer getWrongAnswers() {
        return wrongAnswers;
    }
    
    public void setWrongAnswers(Integer wrongAnswers) {
        this.wrongAnswers = wrongAnswers;
    }
    
    public Double getScore() {
        return score;
    }
    
    public void setScore(Double score) {
        this.score = score;
    }
    
    public Integer getStars() {
        return stars;
    }
    
    public void setStars(Integer stars) {
        this.stars = stars;
    }
    
    public Boolean getIsPassed() {
        return isPassed;
    }
    
    public void setIsPassed(Boolean isPassed) {
        this.isPassed = isPassed;
    }
    
    public Integer getAttempts() {
        return attempts;
    }
    
    public void setAttempts(Integer attempts) {
        this.attempts = attempts;
    }
    
    public String getAnswerRecords() {
        return answerRecords;
    }
    
    public void setAnswerRecords(String answerRecords) {
        this.answerRecords = answerRecords;
    }
    
    public String getWrongQuestions() {
        return wrongQuestions;
    }
    
    public void setWrongQuestions(String wrongQuestions) {
        this.wrongQuestions = wrongQuestions;
    }
    
    public String getPerformanceMetrics() {
        return performanceMetrics;
    }
    
    public void setPerformanceMetrics(String performanceMetrics) {
        this.performanceMetrics = performanceMetrics;
    }
    
    public Double getPronunciationScore() {
        return pronunciationScore;
    }
    
    public void setPronunciationScore(Double pronunciationScore) {
        this.pronunciationScore = pronunciationScore;
    }
    
    public Double getGrammarScore() {
        return grammarScore;
    }
    
    public void setGrammarScore(Double grammarScore) {
        this.grammarScore = grammarScore;
    }
    
    public Double getLogicScore() {
        return logicScore;
    }
    
    public void setLogicScore(Double logicScore) {
        this.logicScore = logicScore;
    }
    
    public String getAiFeedback() {
        return aiFeedback;
    }
    
    public void setAiFeedback(String aiFeedback) {
        this.aiFeedback = aiFeedback;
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
    
    public static class LevelSessionBuilder {
        private Long sessionId;
        private Long userId;
        private Long levelId;
        private String stage;
        private String sessionStatus = "IN_PROGRESS";
        private LocalDateTime startTime;
        private LocalDateTime endTime;
        private Integer durationSeconds;
        private Integer totalQuestions = 0;
        private Integer correctAnswers = 0;
        private Integer wrongAnswers = 0;
        private Double score = 0.0;
        private Integer stars = 0;
        private Boolean isPassed = false;
        private Integer attempts = 1;
        private String answerRecords;
        private String wrongQuestions;
        private String performanceMetrics;
        private Double pronunciationScore;
        private Double grammarScore;
        private Double logicScore;
        private String aiFeedback;
        private LocalDateTime createdAt;
        private LocalDateTime updatedAt;
        
        public LevelSessionBuilder sessionId(Long sessionId) {
            this.sessionId = sessionId;
            return this;
        }
        
        public LevelSessionBuilder userId(Long userId) {
            this.userId = userId;
            return this;
        }
        
        public LevelSessionBuilder levelId(Long levelId) {
            this.levelId = levelId;
            return this;
        }
        
        public LevelSessionBuilder stage(String stage) {
            this.stage = stage;
            return this;
        }
        
        public LevelSessionBuilder sessionStatus(String sessionStatus) {
            this.sessionStatus = sessionStatus;
            return this;
        }
        
        public LevelSessionBuilder startTime(LocalDateTime startTime) {
            this.startTime = startTime;
            return this;
        }
        
        public LevelSessionBuilder endTime(LocalDateTime endTime) {
            this.endTime = endTime;
            return this;
        }
        
        public LevelSessionBuilder durationSeconds(Integer durationSeconds) {
            this.durationSeconds = durationSeconds;
            return this;
        }
        
        public LevelSessionBuilder totalQuestions(Integer totalQuestions) {
            this.totalQuestions = totalQuestions;
            return this;
        }
        
        public LevelSessionBuilder correctAnswers(Integer correctAnswers) {
            this.correctAnswers = correctAnswers;
            return this;
        }
        
        public LevelSessionBuilder wrongAnswers(Integer wrongAnswers) {
            this.wrongAnswers = wrongAnswers;
            return this;
        }
        
        public LevelSessionBuilder score(Double score) {
            this.score = score;
            return this;
        }
        
        public LevelSessionBuilder stars(Integer stars) {
            this.stars = stars;
            return this;
        }
        
        public LevelSessionBuilder isPassed(Boolean isPassed) {
            this.isPassed = isPassed;
            return this;
        }
        
        public LevelSessionBuilder attempts(Integer attempts) {
            this.attempts = attempts;
            return this;
        }
        
        public LevelSessionBuilder answerRecords(String answerRecords) {
            this.answerRecords = answerRecords;
            return this;
        }
        
        public LevelSessionBuilder wrongQuestions(String wrongQuestions) {
            this.wrongQuestions = wrongQuestions;
            return this;
        }
        
        public LevelSessionBuilder performanceMetrics(String performanceMetrics) {
            this.performanceMetrics = performanceMetrics;
            return this;
        }
        
        public LevelSessionBuilder pronunciationScore(Double pronunciationScore) {
            this.pronunciationScore = pronunciationScore;
            return this;
        }
        
        public LevelSessionBuilder grammarScore(Double grammarScore) {
            this.grammarScore = grammarScore;
            return this;
        }
        
        public LevelSessionBuilder logicScore(Double logicScore) {
            this.logicScore = logicScore;
            return this;
        }
        
        public LevelSessionBuilder aiFeedback(String aiFeedback) {
            this.aiFeedback = aiFeedback;
            return this;
        }
        
        public LevelSessionBuilder createdAt(LocalDateTime createdAt) {
            this.createdAt = createdAt;
            return this;
        }
        
        public LevelSessionBuilder updatedAt(LocalDateTime updatedAt) {
            this.updatedAt = updatedAt;
            return this;
        }
        
        public LevelSession build() {
            return new LevelSession(sessionId, userId, levelId, stage, sessionStatus, startTime,
                                   endTime, durationSeconds, totalQuestions, correctAnswers,
                                   wrongAnswers, score, stars, isPassed, attempts, answerRecords,
                                   wrongQuestions, performanceMetrics, pronunciationScore,
                                   grammarScore, logicScore, aiFeedback, createdAt, updatedAt);
        }
    }
}
