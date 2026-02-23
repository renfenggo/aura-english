package com.auraenglish.controller;

import com.auraenglish.service.achievement.AchievementService;
import com.auraenglish.service.rank.LeaderboardService;
import com.auraenglish.dto.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.Set;

@Slf4j
@RestController
@RequestMapping("/v1/achievements")
@RequiredArgsConstructor
@Tag(name = "成就系统", description = "成就解锁和排行榜相关接口")
public class AchievementController {
    
    private final AchievementService achievementService;
    private final LeaderboardService leaderboardService;
    
    @GetMapping
    @Operation(summary = "获取所有成就", description = "获取所有成就及其解锁状态")
    public ApiResponse<List<Map<String, Object>>> getAllAchievements(
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success(achievementService.getAllAchievementsWithStatus(userId));
    }
    
    @GetMapping("/my")
    @Operation(summary = "获取我的成就", description = "获取已解锁的成就列表")
    public ApiResponse<Set<String>> getMyAchievements(
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success(achievementService.getUserAchievements(userId));
    }
    
    @PostMapping("/check")
    @Operation(summary = "检查成就", description = "检查并解锁新成就")
    public ApiResponse<List<Map<String, Object>>> checkAchievements(
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success(achievementService.checkAndUnlockAchievements(userId));
    }
    
    @GetMapping("/stats")
    @Operation(summary = "成就统计", description = "获取成就统计信息")
    public ApiResponse<Map<String, Object>> getAchievementStats(
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        
        Map<String, Object> stats = Map.of(
                "totalAchievements", achievementService.getAchievementCount(userId),
                "totalDiamondRewards", achievementService.getTotalDiamondRewards(userId)
        );
        
        return ApiResponse.success(stats);
    }
    
    @GetMapping("/leaderboard/level")
    @Operation(summary = "等级排行榜", description = "获取等级排行榜")
    public ApiResponse<List<Map<String, Object>>> getLevelLeaderboard(
            @RequestParam(defaultValue = "100") int limit) {
        return ApiResponse.success(leaderboardService.getLevelLeaderboard(limit));
    }
    
    @GetMapping("/leaderboard/experience")
    @Operation(summary = "经验排行榜", description = "获取经验排行榜")
    public ApiResponse<List<Map<String, Object>>> getExperienceLeaderboard(
            @RequestParam(defaultValue = "100") int limit) {
        return ApiResponse.success(leaderboardService.getExperienceLeaderboard(limit));
    }
    
    @GetMapping("/leaderboard/stars")
    @Operation(summary = "星星排行榜", description = "获取星星排行榜")
    public ApiResponse<List<Map<String, Object>>> getStarsLeaderboard(
            @RequestParam(defaultValue = "100") int limit) {
        return ApiResponse.success(leaderboardService.getStarsLeaderboard(limit));
    }
    
    @GetMapping("/leaderboard/weekly")
    @Operation(summary = "周积分排行榜", description = "获取周积分排行榜")
    public ApiResponse<List<Map<String, Object>>> getWeeklyLeaderboard(
            @RequestParam(defaultValue = "100") int limit) {
        return ApiResponse.success(leaderboardService.getWeeklyScoreLeaderboard(limit));
    }
    
    @GetMapping("/rank")
    @Operation(summary = "我的排名", description = "获取用户在各排行榜的排名")
    public ApiResponse<Map<String, Object>> getMyRank(
            @AuthenticationPrincipal UserDetails userDetails) {
        
        Long userId = extractUserId(userDetails);
        return ApiResponse.success(leaderboardService.getUserRankInfo(userId));
    }
    
    private Long extractUserId(UserDetails userDetails) {
        return 1L;
    }
}
