package com.auraenglish.controller;

import com.auraenglish.entity.User;
import com.auraenglish.entity.UserProfile;
import com.auraenglish.service.user.UserService;
import com.auraenglish.dto.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/v1/users")
@RequiredArgsConstructor
@Tag(name = "用户管理", description = "用户信息相关接口")
public class UserController {
    
    private final UserService userService;
    
    @GetMapping("/profile")
    @Operation(summary = "获取用户信息", description = "获取当前登录用户的详细信息")
    public ApiResponse<Map<String, Object>> getProfile(@AuthenticationPrincipal UserDetails userDetails) {
        User user = userService.findByUsername(userDetails.getUsername())
                .orElseThrow(() -> new RuntimeException("用户不存在"));
        
        UserProfile profile = userService.findProfileByUserId(user.getUserId())
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        Map<String, Object> data = new HashMap<>();
        data.put("userId", user.getUserId());
        data.put("username", user.getUsername());
        data.put("nickname", user.getNickname());
        data.put("avatar", user.getAvatarUrl());
        data.put("schoolStage", user.getSchoolStage());
        data.put("grade", user.getGrade());
        data.put("level", profile.getLevel());
        data.put("experience", profile.getExperience());
        data.put("nextLevelExp", calculateNextLevelExp(profile.getLevel()));
        data.put("stamina", profile.getStamina());
        data.put("maxStamina", profile.getMaxStamina());
        data.put("coin", profile.getCoin());
        data.put("diamond", profile.getDiamond());
        data.put("consecutiveDays", profile.getConsecutiveDays());
        data.put("totalStudyTime", profile.getTotalStudyTime());
        data.put("currentLevel", profile.getCurrentLevelId());
        
        return ApiResponse.success(data);
    }
    
    private Long calculateNextLevelExp(Integer level) {
        return (long) Math.pow(level + 1, 2) * 100;
    }
}
