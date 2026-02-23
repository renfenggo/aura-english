package com.auraenglish.controller;

import com.auraenglish.dto.LoginRequest;
import com.auraenglish.dto.RegisterRequest;
import com.auraenglish.entity.User;
import com.auraenglish.service.user.UserService;
import com.auraenglish.util.JwtUtil;
import com.auraenglish.dto.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/v1/auth")
@RequiredArgsConstructor
@Tag(name = "认证管理", description = "用户注册、登录相关接口")
public class AuthController {
    
    private final UserService userService;
    private final JwtUtil jwtUtil;
    
    @PostMapping("/register")
    @Operation(summary = "用户注册", description = "注册新用户账号")
    public ApiResponse<Map<String, Object>> register(@Valid @RequestBody RegisterRequest request) {
        User user = userService.register(request);
        String token = jwtUtil.generateToken(user.getUsername(), user.getUserId());
        
        Map<String, Object> data = new HashMap<>();
        data.put("userId", user.getUserId());
        data.put("username", user.getUsername());
        data.put("token", token);
        data.put("expiresIn", jwtUtil.getExpiration());
        
        return ApiResponse.success("注册成功", data);
    }
    
    @PostMapping("/login")
    @Operation(summary = "用户登录", description = "用户登录获取Token")
    public ApiResponse<Map<String, Object>> login(@Valid @RequestBody LoginRequest request) {
        User user = userService.login(request);
        String token = jwtUtil.generateToken(user.getUsername(), user.getUserId());
        
        Map<String, Object> data = new HashMap<>();
        data.put("userId", user.getUserId());
        data.put("username", user.getUsername());
        data.put("nickname", user.getNickname());
        data.put("avatar", user.getAvatarUrl());
        data.put("token", token);
        data.put("expiresIn", jwtUtil.getExpiration());
        
        return ApiResponse.success("登录成功", data);
    }
    
    @PostMapping("/logout")
    @Operation(summary = "用户登出", description = "用户登出（前端清除Token即可）")
    public ApiResponse<Void> logout() {
        return ApiResponse.success("登出成功", null);
    }
}
