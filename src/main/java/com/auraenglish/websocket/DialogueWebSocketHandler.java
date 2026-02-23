package com.auraenglish.websocket;

import com.auraenglish.service.ai.AIDialogueService;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.simp.SimpMessageHeaderAccessor;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;

import java.util.Map;

@Controller
@RequiredArgsConstructor
public class DialogueWebSocketHandler {
    
    private final AIDialogueService aiDialogueService;
    private final SimpMessagingTemplate messagingTemplate;
    private final ObjectMapper objectMapper;
    
    @MessageMapping("/dialogue.send")
    public void handleMessage(@Payload Map<String, Object> payload, 
                             SimpMessageHeaderAccessor headerAccessor) {
        try {
            Long userId = (Long) headerAccessor.getSessionAttributes().get("userId");
            
            if (userId == null) {
                sendError(headerAccessor.getSessionId(), "用户未登录");
                return;
            }
            
            Long sessionId = Long.valueOf(payload.get("sessionId").toString());
            String message = payload.get("message").toString();
            
            // 创建SendMessageRequest对象
            Map<String, Object> requestMap = Map.of(
                    "sessionId", sessionId,
                    "message", message
            );
            
            Map<String, Object> response = aiDialogueService.sendMessage(userId, requestMap);
            
            messagingTemplate.convertAndSendToUser(
                    userId.toString(),
                    "/queue/dialogue",
                    Map.of(
                            "type", "ai_response",
                            "data", response,
                            "timestamp", System.currentTimeMillis()
                    )
            );
            
            System.out.println("WebSocket message processed for user " + userId + ": sessionId " + sessionId);
            
        } catch (Exception e) {
            System.err.println("Error processing WebSocket message: " + e.getMessage());
            sendError(headerAccessor.getSessionId(), "处理消息失败: " + e.getMessage());
        }
    }
    
    @MessageMapping("/dialogue.start")
    public void startDialogue(@Payload Map<String, Object> payload,
                             SimpMessageHeaderAccessor headerAccessor) {
        try {
            Long userId = (Long) headerAccessor.getSessionAttributes().get("userId");
            
            if (userId == null) {
                sendError(headerAccessor.getSessionId(), "用户未登录");
                return;
            }
            
            Long sceneId = Long.valueOf(payload.get("sceneId").toString());
            
            // 创建StartDialogueRequest对象
            Map<String, Object> requestMap = Map.of(
                    "sceneId", sceneId
            );
            
            Map<String, Object> response = aiDialogueService.startDialogue(
                    userId, 
                    requestMap
            );
            
            messagingTemplate.convertAndSendToUser(
                    userId.toString(),
                    "/queue/dialogue",
                    Map.of(
                            "type", "dialogue_started",
                            "data", response,
                            "timestamp", System.currentTimeMillis()
                    )
            );
            
            System.out.println("WebSocket dialogue started for user " + userId + ": sceneId " + sceneId);
            
        } catch (Exception e) {
            System.err.println("Error starting dialogue: " + e.getMessage());
            sendError(headerAccessor.getSessionId(), "启动对话失败: " + e.getMessage());
        }
    }
    
    private void sendError(String sessionId, String errorMessage) {
        messagingTemplate.convertAndSend(
                "/queue/errors/" + sessionId,
                Map.of(
                        "type", "error",
                        "message", errorMessage,
                        "timestamp", System.currentTimeMillis()
                )
        );
    }
}
