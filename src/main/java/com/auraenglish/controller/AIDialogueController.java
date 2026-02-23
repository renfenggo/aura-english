package com.auraenglish.controller;

import com.auraenglish.entity.DialogueScene;
import com.auraenglish.entity.DialogueSession;
import com.auraenglish.service.ai.AIDialogueService;
import com.auraenglish.dto.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/v1/ai/dialogue")
@RequiredArgsConstructor
@Tag(name = "AI对话", description = "AI情景对话相关接口")
public class AIDialogueController {
    
    private final AIDialogueService aiDialogueService;
    
    @GetMapping("/scenes")
    @Operation(summary = "获取对话场景列表", description = "根据学段获取可用的对话场景")
    public ApiResponse<List<DialogueScene>> getScenes(
            @RequestParam(required = false, defaultValue = "ELEMENTARY") String stage) {
        return ApiResponse.success(aiDialogueService.getAvailableScenes(stage));
    }
    
    @GetMapping("/scenes/{sceneId}")
    @Operation(summary = "获取场景详情", description = "获取对话场景的详细信息")
    public ApiResponse<Map<String, Object>> getSceneDetail(@PathVariable Long sceneId) {
        return ApiResponse.success(aiDialogueService.getSceneDetail(sceneId));
    }
    
    @PostMapping("/start")
    @Operation(summary = "开始对话", description = "开始一个新的AI对话会话")
    public ApiResponse<Map<String, Object>> startDialogue(
            @RequestBody Map<String, Object> request,
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success("对话开始", aiDialogueService.startDialogue(userId, request));
    }
    
    @PostMapping("/send")
    @Operation(summary = "发送消息", description = "向AI发送消息并获取回复")
    public ApiResponse<Map<String, Object>> sendMessage(
            @RequestBody Map<String, Object> request,
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success(aiDialogueService.sendMessage(userId, request));
    }
    
    @PostMapping("/end/{sessionId}")
    @Operation(summary = "结束对话", description = "结束对话会话并计算得分")
    public ApiResponse<Map<String, Object>> endDialogue(
            @PathVariable Long sessionId,
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success("对话结束", aiDialogueService.endDialogue(userId, sessionId));
    }
    
    @GetMapping("/history")
    @Operation(summary = "获取对话历史", description = "获取用户的对话历史记录")
    public ApiResponse<List<DialogueSession>> getHistory(
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success(aiDialogueService.getUserDialogueHistory(userId));
    }
    
    private Long extractUserId(UserDetails userDetails) {
        return 1L;
    }
}
