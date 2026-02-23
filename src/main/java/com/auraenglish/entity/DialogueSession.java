package com.auraenglish.entity;

import jakarta.persistence.*;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import lombok.Builder;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.type.SqlTypes;

import java.time.LocalDateTime;

@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
@Table(name = "dialogue_sessions")
public class DialogueSession {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "session_id")
    private Long sessionId;
    
    @Column(name = "user_id", nullable = false)
    private Long userId;
    
    @Column(name = "scene_id", nullable = false)
    private Long sceneId;
    
    @Column(name = "status", length = 20)
    @Builder.Default
    private String status = "ACTIVE";
    
    @Column(name = "turn_count")
    @Builder.Default
    private Integer turnCount = 0;
    
    @Column(name = "total_score", precision = 5, scale = 2)
    private Double totalScore;
    
    @Column(name = "grammar_errors")
    @Builder.Default
    private Integer grammarErrors = 0;
    
    @Column(name = "vocabulary_used")
    @Builder.Default
    private Integer vocabularyUsed = 0;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "conversation_history", columnDefinition = "jsonb")
    private String conversationHistory;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "feedback_summary", columnDefinition = "jsonb")
    private String feedbackSummary;
    
    @Column(name = "started_at")
    private LocalDateTime startedAt;
    
    @Column(name = "ended_at")
    private LocalDateTime endedAt;
    
    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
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
    
    public Long getSceneId() {
        return sceneId;
    }
    
    public void setSceneId(Long sceneId) {
        this.sceneId = sceneId;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Integer getTurnCount() {
        return turnCount;
    }
    
    public void setTurnCount(Integer turnCount) {
        this.turnCount = turnCount;
    }
    
    public Double getTotalScore() {
        return totalScore;
    }
    
    public void setTotalScore(Double totalScore) {
        this.totalScore = totalScore;
    }
    
    public Integer getGrammarErrors() {
        return grammarErrors;
    }
    
    public void setGrammarErrors(Integer grammarErrors) {
        this.grammarErrors = grammarErrors;
    }
    
    public Integer getVocabularyUsed() {
        return vocabularyUsed;
    }
    
    public void setVocabularyUsed(Integer vocabularyUsed) {
        this.vocabularyUsed = vocabularyUsed;
    }
    
    public String getConversationHistory() {
        return conversationHistory;
    }
    
    public void setConversationHistory(String conversationHistory) {
        this.conversationHistory = conversationHistory;
    }
    
    public String getFeedbackSummary() {
        return feedbackSummary;
    }
    
    public void setFeedbackSummary(String feedbackSummary) {
        this.feedbackSummary = feedbackSummary;
    }
    
    public LocalDateTime getStartedAt() {
        return startedAt;
    }
    
    public void setStartedAt(LocalDateTime startedAt) {
        this.startedAt = startedAt;
    }
    
    public LocalDateTime getEndedAt() {
        return endedAt;
    }
    
    public void setEndedAt(LocalDateTime endedAt) {
        this.endedAt = endedAt;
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
