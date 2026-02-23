package com.auraenglish.controller;

import com.auraenglish.dto.*;
import com.auraenglish.entity.LevelConfig;
import com.auraenglish.entity.Question;
import com.auraenglish.entity.UserLevelRecord;
import com.auraenglish.service.game.GameService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/game")
@Tag(name = "游戏管理", description = "游戏关卡、题目和游戏记录相关接口")
public class GameController {

    private static final Logger log = LoggerFactory.getLogger(GameController.class);
    
    private final GameService gameService;

    public GameController(GameService gameService) {
        this.gameService = gameService;
    }

    @GetMapping("/levels")
    @Operation(summary = "获取所有关卡", description = "获取所有可用的游戏关卡列表")
    public ResponseEntity<ApiResponse<List<LevelConfig>>> getAllLevels() {
        List<LevelConfig> levels = gameService.getAllLevels();
        return ResponseEntity.ok(ApiResponse.success(levels));
    }

    @GetMapping("/levels/{levelId}")
    @Operation(summary = "获取关卡详情", description = "根据关卡ID获取关卡的详细信息")
    public ResponseEntity<ApiResponse<LevelConfig>> getLevelDetail(
            @Parameter(description = "关卡ID") @PathVariable Long levelId) {
        LevelConfig level = gameService.getLevelById(levelId);
        return ResponseEntity.ok(ApiResponse.success(level));
    }

    @GetMapping("/levels/stage/{stage}")
    @Operation(summary = "获取指定学段的关卡", description = "根据学段获取关卡列表（primary/middle/high）")
    public ResponseEntity<ApiResponse<List<LevelConfig>>> getLevelsByStage(
            @Parameter(description = "学段") @PathVariable String stage) {
        List<LevelConfig> levels = gameService.getLevelsByStage(stage);
        return ResponseEntity.ok(ApiResponse.success(levels));
    }

    @GetMapping("/levels/grade/{grade}")
    @Operation(summary = "获取指定年级的关卡", description = "根据年级获取关卡列表")
    public ResponseEntity<ApiResponse<List<LevelConfig>>> getLevelsByGrade(
            @Parameter(description = "年级") @PathVariable Integer grade) {
        List<LevelConfig> levels = gameService.getLevelsByGrade(grade);
        return ResponseEntity.ok(ApiResponse.success(levels));
    }

    @PostMapping("/levels/{levelId}/start")
    @Operation(summary = "开始关卡", description = "开始一个游戏关卡，返回题目列表")
    public ResponseEntity<ApiResponse<Map<String, Object>>> startLevel(
            @Parameter(description = "用户ID") @RequestHeader("X-User-Id") Long userId,
            @Parameter(description = "关卡ID") @PathVariable Long levelId) {
        try {
            Map<String, Object> gameData = gameService.startLevel(userId, levelId);
            return ResponseEntity.ok(ApiResponse.success(gameData));
        } catch (RuntimeException e) {
            log.error("开始关卡失败: {}", e.getMessage());
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @PostMapping("/questions/{questionId}/answer")
    @Operation(summary = "提交答案", description = "提交题目的答案并获取结果")
    public ResponseEntity<ApiResponse<AnswerResultDTO>> submitAnswer(
            @Parameter(description = "用户ID") @RequestHeader("X-User-Id") Long userId,
            @Parameter(description = "题目ID") @PathVariable Long questionId,
            @Valid @RequestBody AnswerSubmitDTO answerDTO) {
        try {
            AnswerResultDTO result = gameService.submitAnswer(userId, questionId, answerDTO);
            return ResponseEntity.ok(ApiResponse.success(result));
        } catch (RuntimeException e) {
            log.error("提交答案失败: {}", e.getMessage());
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @PostMapping("/levels/{levelId}/complete")
    @Operation(summary = "完成关卡", description = "完成关卡并记录成绩")
    public ResponseEntity<ApiResponse<LevelCompleteDTO>> completeLevel(
            @Parameter(description = "用户ID") @RequestHeader("X-User-Id") Long userId,
            @Parameter(description = "关卡ID") @PathVariable Long levelId,
            @Valid @RequestBody LevelCompleteRequestDTO request) {
        try {
            LevelCompleteDTO result = gameService.completeLevel(userId, levelId, request);
            return ResponseEntity.ok(ApiResponse.success(result));
        } catch (RuntimeException e) {
            log.error("完成关卡失败: {}", e.getMessage());
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/users/{userId}/progress")
    @Operation(summary = "获取用户进度", description = "获取用户的游戏进度和解锁状态")
    public ResponseEntity<ApiResponse<UserProgressDTO>> getUserProgress(
            @Parameter(description = "用户ID") @PathVariable Long userId) {
        UserProgressDTO progress = gameService.getUserProgress(userId);
        return ResponseEntity.ok(ApiResponse.success(progress));
    }

    @GetMapping("/users/{userId}/records")
    @Operation(summary = "获取用户关卡记录", description = "获取用户的所有关卡记录")
    public ResponseEntity<ApiResponse<List<UserLevelRecord>>> getUserRecords(
            @Parameter(description = "用户ID") @PathVariable Long userId) {
        List<UserLevelRecord> records = gameService.getUserLevelRecords(userId);
        return ResponseEntity.ok(ApiResponse.success(records));
    }

    @GetMapping("/users/{userId}/records/{levelId}")
    @Operation(summary = "获取用户特定关卡记录", description = "获取用户在特定关卡的记录")
    public ResponseEntity<ApiResponse<UserLevelRecord>> getUserLevelRecord(
            @Parameter(description = "用户ID") @PathVariable Long userId,
            @Parameter(description = "关卡ID") @PathVariable Long levelId) {
        return gameService.getUserLevelRecord(userId, levelId)
                .map(record -> ResponseEntity.ok(ApiResponse.success(record)))
                .orElse(ResponseEntity.ok(ApiResponse.success(null)));
    }

    @PostMapping("/questions")
    @Operation(summary = "创建题目", description = "创建新的题目（管理员功能）")
    public ResponseEntity<ApiResponse<Question>> createQuestion(
            @Valid @RequestBody QuestionCreateDTO questionDTO) {
        Question question = gameService.createQuestion(questionDTO);
        return ResponseEntity.ok(ApiResponse.success(question));
    }

    @GetMapping("/questions/stage/{stage}")
    @Operation(summary = "获取学段题目", description = "获取指定学段的所有题目")
    public ResponseEntity<ApiResponse<List<Question>>> getQuestionsByStage(
            @Parameter(description = "学段") @PathVariable String stage) {
        List<Question> questions = gameService.getQuestionsByLevel(stage);
        return ResponseEntity.ok(ApiResponse.success(questions));
    }

    @PostMapping("/levels")
    @Operation(summary = "创建关卡", description = "创建新的关卡（管理员功能）")
    public ResponseEntity<ApiResponse<LevelConfig>> createLevel(
            @Valid @RequestBody LevelCreateDTO levelDTO) {
        LevelConfig level = gameService.createLevel(levelDTO);
        return ResponseEntity.ok(ApiResponse.success(level));
    }

    @PutMapping("/levels/{levelId}")
    @Operation(summary = "更新关卡", description = "更新关卡配置（管理员功能）")
    public ResponseEntity<ApiResponse<LevelConfig>> updateLevel(
            @Parameter(description = "关卡ID") @PathVariable Long levelId,
            @Valid @RequestBody LevelUpdateDTO levelDTO) {
        LevelConfig level = gameService.updateLevel(levelId, levelDTO);
        return ResponseEntity.ok(ApiResponse.success(level));
    }

    @DeleteMapping("/levels/{levelId}")
    @Operation(summary = "删除关卡", description = "删除关卡（管理员功能）")
    public ResponseEntity<ApiResponse<Void>> deleteLevel(
            @Parameter(description = "关卡ID") @PathVariable Long levelId) {
        gameService.deleteLevel(levelId);
        return ResponseEntity.ok(ApiResponse.success(null));
    }

    @GetMapping("/health")
    @Operation(summary = "健康检查", description = "检查游戏服务是否正常运行")
    public ResponseEntity<ApiResponse<String>> healthCheck() {
        return ResponseEntity.ok(ApiResponse.success("Game service is running"));
    }
}
