package com.auraenglish.dto;

public class AnswerResultDTO {
    
    private Boolean correct;
    
    private String correctAnswer;
    
    private String explanation;
    
    private Integer points;
    
    private Integer combo;
    
    private Integer totalScore;
    
    private String feedback;
    
    public AnswerResultDTO() {
    }
    
    public AnswerResultDTO(Boolean correct, String correctAnswer, String explanation, 
                          Integer points, Integer combo, Integer totalScore, String feedback) {
        this.correct = correct;
        this.correctAnswer = correctAnswer;
        this.explanation = explanation;
        this.points = points;
        this.combo = combo;
        this.totalScore = totalScore;
        this.feedback = feedback;
    }
    
    public static AnswerResultDTOBuilder builder() {
        return new AnswerResultDTOBuilder();
    }
    
    public Boolean getCorrect() {
        return correct;
    }
    
    public void setCorrect(Boolean correct) {
        this.correct = correct;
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
    
    public Integer getPoints() {
        return points;
    }
    
    public void setPoints(Integer points) {
        this.points = points;
    }
    
    public Integer getCombo() {
        return combo;
    }
    
    public void setCombo(Integer combo) {
        this.combo = combo;
    }
    
    public Integer getTotalScore() {
        return totalScore;
    }
    
    public void setTotalScore(Integer totalScore) {
        this.totalScore = totalScore;
    }
    
    public String getFeedback() {
        return feedback;
    }
    
    public void setFeedback(String feedback) {
        this.feedback = feedback;
    }
    
    public static class AnswerResultDTOBuilder {
        private Boolean correct;
        private String correctAnswer;
        private String explanation;
        private Integer points;
        private Integer combo;
        private Integer totalScore;
        private String feedback;
        
        public AnswerResultDTOBuilder() {
        }
        
        public AnswerResultDTOBuilder correct(Boolean correct) {
            this.correct = correct;
            return this;
        }
        
        public AnswerResultDTOBuilder correctAnswer(String correctAnswer) {
            this.correctAnswer = correctAnswer;
            return this;
        }
        
        public AnswerResultDTOBuilder explanation(String explanation) {
            this.explanation = explanation;
            return this;
        }
        
        public AnswerResultDTOBuilder points(Integer points) {
            this.points = points;
            return this;
        }
        
        public AnswerResultDTOBuilder combo(Integer combo) {
            this.combo = combo;
            return this;
        }
        
        public AnswerResultDTOBuilder totalScore(Integer totalScore) {
            this.totalScore = totalScore;
            return this;
        }
        
        public AnswerResultDTOBuilder feedback(String feedback) {
            this.feedback = feedback;
            return this;
        }
        
        public AnswerResultDTO build() {
            return new AnswerResultDTO(correct, correctAnswer, explanation, points, combo, totalScore, feedback);
        }
    }
}
