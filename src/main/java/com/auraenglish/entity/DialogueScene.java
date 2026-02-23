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
@Table(name = "dialogue_scenes")
public class DialogueScene {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "scene_id")
    private Long sceneId;
    
    @Column(name = "scene_code", unique = true, nullable = false, length = 50)
    private String sceneCode;
    
    @Column(name = "scene_name", nullable = false, length = 100)
    private String sceneName;
    
    @Column(name = "stage", nullable = false, length = 20)
    private String stage;
    
    @Column(name = "category", length = 50)
    private String category;
    
    @Column(name = "description", columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "ai_role", length = 50)
    private String aiRole;
    
    @Column(name = "ai_name", length = 50)
    private String aiName;
    
    @Column(name = "ai_avatar_url")
    private String aiAvatarUrl;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "scene_context", columnDefinition = "jsonb")
    private String sceneContext;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "vocabulary_focus", columnDefinition = "jsonb")
    private String vocabularyFocus;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "grammar_focus", columnDefinition = "jsonb")
    private String grammarFocus;
    
    @Column(name = "difficulty")
    @Builder.Default
    private Integer difficulty = 1;
    
    @Column(name = "estimated_time")
    private Integer estimatedTime;
    
    @Column(name = "is_active")
    @Builder.Default
    private Boolean isActive = true;
    
    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    public Long getSceneId() {
        return sceneId;
    }
    
    public void setSceneId(Long sceneId) {
        this.sceneId = sceneId;
    }
    
    public String getSceneCode() {
        return sceneCode;
    }
    
    public void setSceneCode(String sceneCode) {
        this.sceneCode = sceneCode;
    }
    
    public String getSceneName() {
        return sceneName;
    }
    
    public void setSceneName(String sceneName) {
        this.sceneName = sceneName;
    }
    
    public String getStage() {
        return stage;
    }
    
    public void setStage(String stage) {
        this.stage = stage;
    }
    
    public String getCategory() {
        return category;
    }
    
    public void setCategory(String category) {
        this.category = category;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getAiRole() {
        return aiRole;
    }
    
    public void setAiRole(String aiRole) {
        this.aiRole = aiRole;
    }
    
    public String getAiName() {
        return aiName;
    }
    
    public void setAiName(String aiName) {
        this.aiName = aiName;
    }
    
    public String getAiAvatarUrl() {
        return aiAvatarUrl;
    }
    
    public void setAiAvatarUrl(String aiAvatarUrl) {
        this.aiAvatarUrl = aiAvatarUrl;
    }
    
    public String getSceneContext() {
        return sceneContext;
    }
    
    public void setSceneContext(String sceneContext) {
        this.sceneContext = sceneContext;
    }
    
    public String getVocabularyFocus() {
        return vocabularyFocus;
    }
    
    public void setVocabularyFocus(String vocabularyFocus) {
        this.vocabularyFocus = vocabularyFocus;
    }
    
    public String getGrammarFocus() {
        return grammarFocus;
    }
    
    public void setGrammarFocus(String grammarFocus) {
        this.grammarFocus = grammarFocus;
    }
    
    public Integer getDifficulty() {
        return difficulty;
    }
    
    public void setDifficulty(Integer difficulty) {
        this.difficulty = difficulty;
    }
    
    public Integer getEstimatedTime() {
        return estimatedTime;
    }
    
    public void setEstimatedTime(Integer estimatedTime) {
        this.estimatedTime = estimatedTime;
    }
    
    public Boolean getIsActive() {
        return isActive;
    }
    
    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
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
