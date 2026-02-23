package com.auraenglish.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public class QuestionCreateDTO {
    
    @NotBlank(message = "题目类型不能为空")
    private String questionType;
    
    @NotBlank(message = "学段不能为空")
    private String stage;
    
    @NotNull(message = "难度不能为空")
    private Integer difficulty;
    
    @NotBlank(message = "题目内容不能为空")
    private String content;
    
    private String options;
    
    @NotBlank(message = "正确答案不能为空")
    private String correctAnswer;
    
    private String explanation;
    
    private String[] knowledgePoints;
    
    private String imageUrl;
    
    private String audioUrl;
    
    public QuestionCreateDTO() {
    }
    
    public QuestionCreateDTO(String questionType, String stage, Integer difficulty, String content, 
                             String options, String correctAnswer, String explanation, 
                             String[] knowledgePoints, String imageUrl, String audioUrl) {
        this.questionType = questionType;
        this.stage = stage;
        this.difficulty = difficulty;
        this.content = content;
        this.options = options;
        this.correctAnswer = correctAnswer;
        this.explanation = explanation;
        this.knowledgePoints = knowledgePoints;
        this.imageUrl = imageUrl;
        this.audioUrl = audioUrl;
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
    
    public String getCorrectAnswer() {
        return correctAnswer;
    }
    
    public void setCorrectAnswer(String correctAnswer) {
        this.correctAnswer = correctAnswer;
    }
    
    public String getExplanation() {
        return explanation;
    }
    
    public void setExplanation(String explanation) {
        this.explanation = explanation;
    }
    
    public String[] getKnowledgePoints() {
        return knowledgePoints;
    }
    
    public void setKnowledgePoints(String[] knowledgePoints) {
        this.knowledgePoints = knowledgePoints;
    }
    
    public String getImageUrl() {
        return imageUrl;
    }
    
    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }
    
    public String getAudioUrl() {
        return audioUrl;
    }
    
    public void setAudioUrl(String audioUrl) {
        this.audioUrl = audioUrl;
    }
}
