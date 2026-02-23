package com.auraenglish.dto;

import java.util.List;

public class StartLevelRequest {
    
    private Long levelId;
    
    public StartLevelRequest() {
    }
    
    public StartLevelRequest(Long levelId) {
        this.levelId = levelId;
    }
    
    public Long getLevelId() {
        return levelId;
    }
    
    public void setLevelId(Long levelId) {
        this.levelId = levelId;
    }
}
