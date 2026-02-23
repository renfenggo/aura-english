package com.auraenglish.dto;

public class StartDialogueRequest {
    
    private Long sceneId;
    
    public StartDialogueRequest() {
    }
    
    public StartDialogueRequest(Long sceneId) {
        this.sceneId = sceneId;
    }
    
    public Long getSceneId() {
        return sceneId;
    }
    
    public void setSceneId(Long sceneId) {
        this.sceneId = sceneId;
    }
}
