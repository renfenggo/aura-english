package com.auraenglish.entity;

import jakarta.persistence.*;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.type.SqlTypes;

import java.time.LocalDateTime;

@Entity
@Table(name = "questions")
public class Question {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "question_id")
    private Long questionId;
    
    @Column(name = "question_type", nullable = false, length = 30)
    private String questionType;
    
    @Column(name = "stage", nullable = false, length = 20)
    private String stage;
    
    @Column(name = "difficulty")
    private Integer difficulty = 1;
    
    @Column(name = "content", nullable = false, columnDefinition = "TEXT")
    private String content;
    
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "options", columnDefinition = "jsonb")
    private String options;
    
    @Column(name = "answer", nullable = false, columnDefinition = "TEXT")
    private String answer;
    
    @Column(name = "analysis", columnDefinition = "TEXT")
    private String analysis;
    
    @JdbcTypeCode(SqlTypes.ARRAY)
    @Column(name = "knowledge_points", columnDefinition = "TEXT[]")
    private String[] knowledgePoints;
    
    @Column(name = "audio_url")
    private String audioUrl;
    
    @Column(name = "image_url")
    private String imageUrl;
    
    @Column(name = "use_count")
    private Integer useCount = 0;
    
    @Column(name = "correct_count")
    private Integer correctCount = 0;
    
    @Column(name = "status", length = 20)
    private String status = "ACTIVE";
    
    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    public Question() {}
    
    public Question(Long questionId, String questionType, String stage, Integer difficulty,
                   String content, String options, String answer, String analysis,
                   String[] knowledgePoints, String audioUrl, String imageUrl,
                   Integer useCount, Integer correctCount, String status,
                   LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.questionId = questionId;
        this.questionType = questionType;
        this.stage = stage;
        this.difficulty = difficulty != null ? difficulty : 1;
        this.content = content;
        this.options = options;
        this.answer = answer;
        this.analysis = analysis;
        this.knowledgePoints = knowledgePoints;
        this.audioUrl = audioUrl;
        this.imageUrl = imageUrl;
        this.useCount = useCount != null ? useCount : 0;
        this.correctCount = correctCount != null ? correctCount : 0;
        this.status = status != null ? status : "ACTIVE";
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }
    
    public static QuestionBuilder builder() {
        return new QuestionBuilder();
    }
    
    public static class QuestionBuilder {
        private Long questionId;
        private String questionType;
        private String stage;
        private Integer difficulty = 1;
        private String content;
        private String options;
        private String answer;
        private String analysis;
        private String[] knowledgePoints;
        private String audioUrl;
        private String imageUrl;
        private Integer useCount = 0;
        private Integer correctCount = 0;
        private String status = "ACTIVE";
        private LocalDateTime createdAt;
        private LocalDateTime updatedAt;
        
        public QuestionBuilder questionId(Long questionId) {
            this.questionId = questionId;
            return this;
        }
        
        public QuestionBuilder questionType(String questionType) {
            this.questionType = questionType;
            return this;
        }
        
        public QuestionBuilder stage(String stage) {
            this.stage = stage;
            return this;
        }
        
        public QuestionBuilder difficulty(Integer difficulty) {
            this.difficulty = difficulty;
            return this;
        }
        
        public QuestionBuilder content(String content) {
            this.content = content;
            return this;
        }
        
        public QuestionBuilder options(String options) {
            this.options = options;
            return this;
        }
        
        public QuestionBuilder answer(String answer) {
            this.answer = answer;
            return this;
        }
        
        public QuestionBuilder analysis(String analysis) {
            this.analysis = analysis;
            return this;
        }
        
        public QuestionBuilder knowledgePoints(String[] knowledgePoints) {
            this.knowledgePoints = knowledgePoints;
            return this;
        }
        
        public QuestionBuilder audioUrl(String audioUrl) {
            this.audioUrl = audioUrl;
            return this;
        }
        
        public QuestionBuilder imageUrl(String imageUrl) {
            this.imageUrl = imageUrl;
            return this;
        }
        
        public QuestionBuilder useCount(Integer useCount) {
            this.useCount = useCount;
            return this;
        }
        
        public QuestionBuilder correctCount(Integer correctCount) {
            this.correctCount = correctCount;
            return this;
        }
        
        public QuestionBuilder status(String status) {
            this.status = status;
            return this;
        }
        
        public QuestionBuilder createdAt(LocalDateTime createdAt) {
            this.createdAt = createdAt;
            return this;
        }
        
        public QuestionBuilder updatedAt(LocalDateTime updatedAt) {
            this.updatedAt = updatedAt;
            return this;
        }
        
        public Question build() {
            return new Question(questionId, questionType, stage, difficulty, content, options,
                              answer, analysis, knowledgePoints, audioUrl, imageUrl,
                              useCount, correctCount, status, createdAt, updatedAt);
        }
    }
    
    public Long getQuestionId() {
        return questionId;
    }
    
    public void setQuestionId(Long questionId) {
        this.questionId = questionId;
    }
    
    public String getQuestionType() {
        return questionType;
    }
    
    public void setQuestionType(String questionType) {
        this.questionType = questionType;
    }
    
    public String getStage() {
        return stage;
    }
    
    public void setStage(String stage) {
        this.stage = stage;
    }
    
    public Integer getDifficulty() {
        return difficulty;
    }
    
    public void setDifficulty(Integer difficulty) {
        this.difficulty = difficulty;
    }
    
    public String getContent() {
        return content;
    }
    
    public void setContent(String content) {
        this.content = content;
    }
    
    public String getOptions() {
        return options;
    }
    
    public void setOptions(String options) {
        this.options = options;
    }
    
    public String getAnswer() {
        return answer;
    }
    
    public void setAnswer(String answer) {
        this.answer = answer;
    }
    
    public String getAnalysis() {
        return analysis;
    }
    
    public void setAnalysis(String analysis) {
        this.analysis = analysis;
    }
    
    public String[] getKnowledgePoints() {
        return knowledgePoints;
    }
    
    public void setKnowledgePoints(String[] knowledgePoints) {
        this.knowledgePoints = knowledgePoints;
    }
    
    public String getAudioUrl() {
        return audioUrl;
    }
    
    public void setAudioUrl(String audioUrl) {
        this.audioUrl = audioUrl;
    }
    
    public String getImageUrl() {
        return imageUrl;
    }
    
    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }
    
    public Integer getUseCount() {
        return useCount;
    }
    
    public void setUseCount(Integer useCount) {
        this.useCount = useCount;
    }
    
    public Integer getCorrectCount() {
        return correctCount;
    }
    
    public void setCorrectCount(Integer correctCount) {
        this.correctCount = correctCount;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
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
