package com.auraenglish.service.game;

import com.auraenglish.dto.AnswerResultDTO;
import com.auraenglish.dto.AnswerSubmitDTO;
import com.auraenglish.dto.CompleteLevelRequest;
import com.auraenglish.dto.LevelCompleteDTO;
import com.auraenglish.dto.LevelCompleteRequestDTO;
import com.auraenglish.dto.LevelCreateDTO;
import com.auraenglish.dto.LevelUpdateDTO;
import com.auraenglish.dto.QuestionCreateDTO;
import com.auraenglish.dto.StartLevelRequest;
import com.auraenglish.dto.SubmitAnswerRequest;
import com.auraenglish.dto.UserProgressDTO;
import com.auraenglish.entity.LevelConfig;
import com.auraenglish.entity.Question;
import com.auraenglish.entity.User;
import com.auraenglish.entity.UserLevelRecord;
import com.auraenglish.entity.UserProfile;
import com.auraenglish.repository.LevelConfigRepository;
import com.auraenglish.repository.QuestionRepository;
import com.auraenglish.repository.UserLevelRecordRepository;
import com.auraenglish.repository.UserProfileRepository;
import com.auraenglish.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class GameService {
    
    private static final Logger log = LoggerFactory.getLogger(GameService.class);
    
    private final LevelConfigRepository levelConfigRepository;
    private final QuestionRepository questionRepository;
    private final UserLevelRecordRepository userLevelRecordRepository;
    private final UserRepository userRepository;
    private final UserProfileRepository userProfileRepository;
    
    public GameService(LevelConfigRepository levelConfigRepository,
                      QuestionRepository questionRepository,
                      UserLevelRecordRepository userLevelRecordRepository,
                      UserRepository userRepository,
                      UserProfileRepository userProfileRepository) {
        this.levelConfigRepository = levelConfigRepository;
        this.questionRepository = questionRepository;
        this.userLevelRecordRepository = userLevelRecordRepository;
        this.userRepository = userRepository;
        this.userProfileRepository = userProfileRepository;
    }
    
    @Transactional(readOnly = true)
    @Cacheable(value = "levelConfigs", key = "#stage")
    public List<LevelConfig> getLevelsByStage(String stage) {
        return levelConfigRepository.findByStageOrderByLevelNumber(stage);
    }
    
    @Transactional(readOnly = true)
    @Cacheable(value = "levelConfigs", key = "'all'")
    public List<LevelConfig> getAllLevels() {
        return levelConfigRepository.findAll();
    }
    
    @Transactional(readOnly = true)
    @Cacheable(value = "levelConfigs", key = "#levelId")
    public LevelConfig getLevelById(Long levelId) {
        return levelConfigRepository.findById(levelId)
                .orElseThrow(() -> new RuntimeException("关卡不存在"));
    }
    
    @Transactional(readOnly = true)
    @Cacheable(value = "questions", key = "#stage")
    public List<Question> getQuestionsByLevel(String stage) {
        return questionRepository.findByStageOrderByQuestionId(stage);
    }
    
    @Transactional(readOnly = true)
    public Map<String, Object> getLevelDetail(Long levelId, Long userId) {
        LevelConfig level = levelConfigRepository.findById(levelId)
                .orElseThrow(() -> new RuntimeException("关卡不存在"));
        
        List<Question> questions = questionRepository.findByStageOrderByQuestionId(level.getStage());
        
        Optional<UserLevelRecord> recordOpt = userLevelRecordRepository.findByUserIdAndLevelId(userId, levelId);
        
        Map<String, Object> result = new HashMap<>();
        result.put("level", level);
        result.put("questions", questions.stream().map(this::maskQuestion).collect(Collectors.toList()));
        result.put("userRecord", recordOpt.orElse(null));
        result.put("isUnlocked", checkLevelUnlocked(level, userId));
        
        return result;
    }
    
    @Transactional
    public Map<String, Object> startLevel(Long userId, Long levelId) {
        LevelConfig level = levelConfigRepository.findById(levelId)
                .orElseThrow(() -> new RuntimeException("关卡不存在"));
        
        if (!checkLevelUnlocked(level, userId)) {
            throw new RuntimeException("关卡未解锁");
        }
        
        UserProfile profile = userProfileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        if (profile.getStamina() < level.getStaminaCost()) {
            throw new RuntimeException("体力不足");
        }
        
        profile.setStamina(profile.getStamina() - level.getStaminaCost());
        userProfileRepository.save(profile);
        
        UserLevelRecord record = userLevelRecordRepository.findByUserIdAndLevelId(userId, levelId)
                .orElseGet(() -> UserLevelRecord.builder()
                        .userId(userId)
                        .levelId(levelId)
                        .status("IN_PROGRESS")
                        .attempts(0)
                        .build());
        
        record.setAttempts(record.getAttempts() + 1);
        record.setStatus("IN_PROGRESS");
        record.setLastPlayAt(LocalDateTime.now());
        userLevelRecordRepository.save(record);
        
        List<Question> questions = questionRepository.findByStageOrderByQuestionId(level.getStage());
        
        Map<String, Object> result = new HashMap<>();
        result.put("level", level);
        result.put("questions", questions.stream().map(this::maskQuestion).collect(Collectors.toList()));
        result.put("userRecord", record);
        result.put("startTime", System.currentTimeMillis());
        
        log.info("User {} started level {}", userId, levelId);
        
        return result;
    }
    
    @Transactional
    public Map<String, Object> submitAnswer(Long userId, SubmitAnswerRequest request) {
        Question question = questionRepository.findById(request.getQuestionId())
                .orElseThrow(() -> new RuntimeException("题目不存在"));
        
        boolean isCorrect = checkAnswer(question, request.getUserAnswer());
        
        Map<String, Object> result = new HashMap<>();
        result.put("isCorrect", isCorrect);
        result.put("correctAnswer", isCorrect ? null : question.getAnswer());
        result.put("explanation", question.getAnalysis());
        result.put("points", isCorrect ? 10 : 0);
        
        return result;
    }
    
    @Transactional
    public Map<String, Object> completeLevel(Long userId, CompleteLevelRequest request) {
        LevelConfig level = levelConfigRepository.findById(request.getLevelId())
                .orElseThrow(() -> new RuntimeException("关卡不存在"));
        
        List<Question> questions = questionRepository.findByStageOrderByQuestionId(level.getStage());
        
        int correctCount = 0;
        int totalPoints = 0;
        int earnedPoints = 0;
        
        Map<Long, Question> questionMap = questions.stream()
                .collect(Collectors.toMap(Question::getQuestionId, q -> q));
        
        for (CompleteLevelRequest.AnswerRecord answer : request.getAnswers()) {
            Question question = questionMap.get(answer.getQuestionId());
            if (question != null) {
                totalPoints += 10;
                if (answer.getIsCorrect()) {
                    correctCount++;
                    earnedPoints += 10;
                }
            }
        }
        
        BigDecimal score = BigDecimal.valueOf(earnedPoints)
                .multiply(BigDecimal.valueOf(100))
                .divide(BigDecimal.valueOf(totalPoints > 0 ? totalPoints : 1), 2, RoundingMode.HALF_UP);
        
        int stars = calculateStars(score);
        
        String status = score.compareTo(level.getPassScore()) >= 0 ? "PASSED" : "FAILED";
        if (stars == 3) {
            status = "PERFECT";
        }
        
        UserLevelRecord record = userLevelRecordRepository.findByUserIdAndLevelId(userId, request.getLevelId())
                .orElseThrow(() -> new RuntimeException("关卡记录不存在"));
        
        boolean isFirstPass = false;
        if ("PASSED".equals(status) || "PERFECT".equals(status)) {
            if (record.getFirstPassAt() == null) {
                record.setFirstPassAt(LocalDateTime.now());
                isFirstPass = true;
            }
        }
        
        if (record.getBestScore() == null || score.compareTo(record.getBestScore()) > 0) {
            record.setBestScore(score);
        }
        
        if (record.getBestTime() == null || request.getTotalTime() < record.getBestTime()) {
            record.setBestTime(request.getTotalTime());
        }
        
        if (stars > record.getStars()) {
            record.setStars(stars);
        }
        
        record.setStatus(status);
        record.setLastPlayAt(LocalDateTime.now());
        userLevelRecordRepository.save(record);
        
        int coinReward = 0;
        int expReward = 0;
        
        if (isFirstPass) {
            coinReward = level.getCoinReward();
            expReward = level.getExperienceReward();
            
            UserProfile profile = userProfileRepository.findByUserUserId(userId)
                    .orElseThrow(() -> new RuntimeException("用户画像不存在"));
            
            profile.setCoin(profile.getCoin() + coinReward);
            profile.setExperience(profile.getExperience() + expReward);
            profile.setTotalQuestions(profile.getTotalQuestions() + questions.size());
            profile.setCorrectQuestions(profile.getCorrectQuestions() + correctCount);
            
            Integer newLevel = (int) Math.floor(Math.sqrt(profile.getExperience() / 100.0));
            if (newLevel > profile.getLevel()) {
                profile.setLevel(newLevel);
                log.info("User {} leveled up to {}", userId, newLevel);
            }
            
            userProfileRepository.save(profile);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("score", score);
        result.put("stars", stars);
        result.put("status", status);
        result.put("correctCount", correctCount);
        result.put("totalQuestions", questions.size());
        result.put("isFirstPass", isFirstPass);
        result.put("coinReward", coinReward);
        result.put("expReward", expReward);
        
        log.info("User {} completed level {} with score {} and {} stars", userId, request.getLevelId(), score, stars);
        
        return result;
    }
    
    private boolean checkLevelUnlocked(LevelConfig level, Long userId) {
        if (level.getLevelNumber() == 1) {
            return true;
        }
        
        if (level.getPrerequisites() == null || level.getPrerequisites().length == 0) {
            LevelConfig prevLevel = levelConfigRepository.findByLevelNumber(level.getLevelNumber() - 1)
                    .orElse(null);
            if (prevLevel != null) {
                return userLevelRecordRepository.findByUserIdAndLevelId(userId, prevLevel.getLevelId())
                        .map(r -> "PASSED".equals(r.getStatus()) || "PERFECT".equals(r.getStatus()))
                        .orElse(false);
            }
            return true;
        }
        
        for (Integer prereqLevelNum : level.getPrerequisites()) {
            LevelConfig prereqLevel = levelConfigRepository.findByLevelNumber(prereqLevelNum)
                    .orElse(null);
            if (prereqLevel != null) {
                boolean passed = userLevelRecordRepository.findByUserIdAndLevelId(userId, prereqLevel.getLevelId())
                        .map(r -> "PASSED".equals(r.getStatus()) || "PERFECT".equals(r.getStatus()))
                        .orElse(false);
                if (!passed) {
                    return false;
                }
            }
        }
        
        return true;
    }
    
    private boolean checkAnswer(Question question, String userAnswer) {
        if (userAnswer == null || userAnswer.trim().isEmpty()) {
            return false;
        }
        
        String correctAnswer = question.getAnswer().trim().toLowerCase();
        String normalizedUserAnswer = userAnswer.trim().toLowerCase();
        
        return correctAnswer.equals(normalizedUserAnswer);
    }
    
    private int calculateStars(BigDecimal score) {
        if (score.compareTo(new BigDecimal("90")) >= 0) {
            return 3;
        } else if (score.compareTo(new BigDecimal("70")) >= 0) {
            return 2;
        } else if (score.compareTo(new BigDecimal("60")) >= 0) {
            return 1;
        }
        return 0;
    }
    
    private Map<String, Object> maskQuestion(Question question) {
        Map<String, Object> masked = new HashMap<>();
        masked.put("questionId", question.getQuestionId());
        masked.put("questionType", question.getQuestionType());
        masked.put("content", question.getContent());
        masked.put("options", question.getOptions());
        masked.put("audioUrl", question.getAudioUrl());
        masked.put("imageUrl", question.getImageUrl());
        masked.put("difficulty", question.getDifficulty());
        masked.put("stage", question.getStage());
        return masked;
    }
    
    /**
     * 核心关卡完成业务逻辑
     * @param userId 用户ID
     * @param levelId 关卡ID
     * @param correctCount 正确题数
     * @param totalQuestions 总题数
     * @param totalTime 总用时（毫秒）
     * @return 关卡完成结果
     */
    private LevelCompleteDTO processLevelCompletion(Long userId, Long levelId, 
                                               int correctCount, int totalQuestions, 
                                               Integer totalTime) {
        LevelConfig level = levelConfigRepository.findById(levelId)
                .orElseThrow(() -> new RuntimeException("关卡不存在"));
        
        List<Question> questions = questionRepository.findByStageOrderByQuestionId(level.getStage());
        
        int totalPoints = totalQuestions * 10;
        int earnedPoints = correctCount * 10;
        
        BigDecimal score = BigDecimal.valueOf(earnedPoints)
                .multiply(BigDecimal.valueOf(100))
                .divide(BigDecimal.valueOf(totalPoints > 0 ? totalPoints : 1), 2, RoundingMode.HALF_UP);
        
        int stars = calculateStars(score);
        
        String status = score.compareTo(level.getPassScore()) >= 0 ? "PASSED" : "FAILED";
        if (stars == 3) {
            status = "PERFECT";
        }
        
        UserLevelRecord record = userLevelRecordRepository.findByUserIdAndLevelId(userId, levelId)
                .orElseGet(() -> UserLevelRecord.builder()
                        .userId(userId)
                        .levelId(levelId)
                        .status(status)
                        .attempts(0)
                        .build());
        
        boolean isFirstPass = false;
        if ("PASSED".equals(status) || "PERFECT".equals(status)) {
            if (record.getFirstPassAt() == null) {
                record.setFirstPassAt(LocalDateTime.now());
                isFirstPass = true;
            }
        }
        
        if (record.getBestScore() == null || score.compareTo(record.getBestScore()) > 0) {
            record.setBestScore(score);
        }
        
        if (record.getBestTime() == null || (totalTime != null && totalTime < record.getBestTime())) {
            record.setBestTime(totalTime);
        }
        
        if (stars > record.getStars()) {
            record.setStars(stars);
        }
        
        record.setStatus(status);
        record.setLastPlayAt(LocalDateTime.now());
        userLevelRecordRepository.save(record);
        
        int coinReward = 0;
        int expReward = 0;
        
        if (isFirstPass) {
            coinReward = level.getCoinReward();
            expReward = level.getExperienceReward();
            
            UserProfile profile = userProfileRepository.findByUserUserId(userId)
                    .orElseThrow(() -> new RuntimeException("用户画像不存在"));
            
            profile.setCoin(profile.getCoin() + coinReward);
            profile.setExperience(profile.getExperience() + expReward);
            profile.setTotalQuestions(profile.getTotalQuestions() + questions.size());
            profile.setCorrectQuestions(profile.getCorrectQuestions() + correctCount);
            
            Integer newLevel = (int) Math.floor(Math.sqrt(profile.getExperience() / 100.0));
            if (newLevel > profile.getLevel()) {
                profile.setLevel(newLevel);
                log.info("User {} leveled up to {}", userId, newLevel);
            }
            
            userProfileRepository.save(profile);
        }
        
        return LevelCompleteDTO.builder()
                .levelId(levelId)
                .score(score)
                .stars(stars)
                .status(status)
                .correctCount(correctCount)
                .totalQuestions(questions.size())
                .isFirstPass(isFirstPass)
                .coinReward(coinReward)
                .expReward(expReward)
                .completedAt(LocalDateTime.now())
                .build();
    }
    
    @Transactional(readOnly = true)
    public List<LevelConfig> getLevelsByGrade(Integer grade) {
        return levelConfigRepository.findByGradeOrderByLevelNumber(grade);
    }
    
    @Transactional
    public AnswerResultDTO submitAnswer(Long userId, Long questionId, AnswerSubmitDTO answerDTO) {
        Question question = questionRepository.findById(questionId)
                .orElseThrow(() -> new RuntimeException("题目不存在"));
        
        boolean isCorrect = checkAnswer(question, answerDTO.getAnswer());
        
        return AnswerResultDTO.builder()
                .correct(isCorrect)
                .correctAnswer(isCorrect ? null : question.getAnswer())
                .explanation(question.getAnalysis())
                .points(isCorrect ? 10 : 0)
                .build();
    }
    
    @Transactional
    public LevelCompleteDTO completeLevel(Long userId, Long levelId, LevelCompleteRequestDTO request) {
        LevelConfig level = levelConfigRepository.findById(levelId)
                .orElseThrow(() -> new RuntimeException("关卡不存在"));
        
        List<Question> questions = questionRepository.findByStageOrderByQuestionId(level.getStage());
        
        int correctCount = 0;
        int totalPoints = 0;
        int earnedPoints = 0;
        
        Map<Long, Question> questionMap = questions.stream()
                .collect(Collectors.toMap(Question::getQuestionId, q -> q));
        
        for (Map<String, Object> answer : request.getAnswers()) {
            Long qId = Long.valueOf(answer.get("questionId").toString());
            Boolean isCorrect = (Boolean) answer.get("isCorrect");
            Question question = questionMap.get(qId);
            if (question != null) {
                totalPoints += 10;
                if (isCorrect) {
                    correctCount++;
                    earnedPoints += 10;
                }
            }
        }
        
        BigDecimal score = BigDecimal.valueOf(earnedPoints)
                .multiply(BigDecimal.valueOf(100))
                .divide(BigDecimal.valueOf(totalPoints > 0 ? totalPoints : 1), 2, RoundingMode.HALF_UP);
        
        int stars = calculateStars(score);
        
        String status = score.compareTo(level.getPassScore()) >= 0 ? "PASSED" : "FAILED";
        if (stars == 3) {
            status = "PERFECT";
        }
        
        final String finalStatus = status;
        UserLevelRecord record = userLevelRecordRepository.findByUserIdAndLevelId(userId, levelId)
                .orElseGet(() -> UserLevelRecord.builder()
                        .userId(userId)
                        .levelId(levelId)
                        .status(finalStatus)
                        .attempts(0)
                        .build());
        
        boolean isFirstPass = false;
        if ("PASSED".equals(status) || "PERFECT".equals(status)) {
            if (record.getFirstPassAt() == null) {
                record.setFirstPassAt(LocalDateTime.now());
                isFirstPass = true;
            }
        }
        
        if (record.getBestScore() == null || score.compareTo(record.getBestScore()) > 0) {
            record.setBestScore(score);
        }
        
        if (record.getBestTime() == null || request.getTotalTime() < record.getBestTime()) {
            record.setBestTime(request.getTotalTime());
        }
        
        if (stars > record.getStars()) {
            record.setStars(stars);
        }
        
        record.setStatus(status);
        record.setLastPlayAt(LocalDateTime.now());
        userLevelRecordRepository.save(record);
        
        int coinReward = 0;
        int expReward = 0;
        
        if (isFirstPass) {
            coinReward = level.getCoinReward();
            expReward = level.getExperienceReward();
            
            UserProfile profile = userProfileRepository.findByUserUserId(userId)
                    .orElseThrow(() -> new RuntimeException("用户画像不存在"));
            
            profile.setCoin(profile.getCoin() + coinReward);
            profile.setExperience(profile.getExperience() + expReward);
            profile.setTotalQuestions(profile.getTotalQuestions() + questions.size());
            profile.setCorrectQuestions(profile.getCorrectQuestions() + correctCount);
            
            Integer newLevel = (int) Math.floor(Math.sqrt(profile.getExperience() / 100.0));
            if (newLevel > profile.getLevel()) {
                profile.setLevel(newLevel);
                log.info("User {} leveled up to {}", userId, newLevel);
            }
            
            userProfileRepository.save(profile);
        }
        
        return LevelCompleteDTO.builder()
                .score(score)
                .stars(stars)
                .status(status)
                .correctCount(correctCount)
                .totalQuestions(questions.size())
                .isFirstPass(isFirstPass)
                .coinReward(coinReward)
                .expReward(expReward)
                .build();
    }
    
    @Transactional(readOnly = true)
    public UserProgressDTO getUserProgress(Long userId) {
        List<UserLevelRecord> records = userLevelRecordRepository.findByUserIdOrderByLevelId(userId);
        
        int totalLevels = (int) levelConfigRepository.count();
        int passedLevels = userLevelRecordRepository.countPassedLevelsByUserId(userId);
        int totalStars = userLevelRecordRepository.sumStarsByUserId(userId).orElse(0);
        
        return UserProgressDTO.builder()
                .totalLevels(totalLevels)
                .passedLevels(passedLevels)
                .totalStars(totalStars)
                .completionRate(totalLevels > 0 ? (double) passedLevels / totalLevels * 100 : 0)
                .build();
    }
    
    @Transactional(readOnly = true)
    public List<UserLevelRecord> getUserLevelRecords(Long userId) {
        return userLevelRecordRepository.findByUserIdOrderByLevelId(userId);
    }
    
    @Transactional(readOnly = true)
    public Optional<UserLevelRecord> getUserLevelRecord(Long userId, Long levelId) {
        return userLevelRecordRepository.findByUserIdAndLevelId(userId, levelId);
    }
    
    @Transactional
    public Question createQuestion(QuestionCreateDTO dto) {
        Question question = Question.builder()
                .questionType(dto.getQuestionType())
                .stage(dto.getStage())
                .difficulty(dto.getDifficulty())
                .content(dto.getContent())
                .options(dto.getOptions())
                .answer(dto.getCorrectAnswer())
                .analysis(dto.getExplanation())
                .knowledgePoints(dto.getKnowledgePoints())
                .audioUrl(dto.getAudioUrl())
                .imageUrl(dto.getImageUrl())
                .status("ACTIVE")
                .build();
        return questionRepository.save(question);
    }
    
    @Transactional
    public LevelConfig createLevel(LevelCreateDTO dto) {
        LevelConfig level = LevelConfig.builder()
                .levelNumber(dto.getLevelNumber())
                .stage(dto.getStage())
                .theme(dto.getTheme())
                .title(dto.getTitle())
                .description(dto.getDescription())
                .levelType(dto.getLevelType())
                .difficulty(dto.getDifficulty())
                .staminaCost(dto.getStaminaCost())
                .passScore(dto.getPassScore())
                .maxScore(dto.getMaxScore())
                .experienceReward(dto.getExperienceReward())
                .coinReward(dto.getCoinReward())
                .gameConfig(dto.getGameConfig())
                .prerequisites(dto.getPrerequisites())
                .build();
        return levelConfigRepository.save(level);
    }
    
    @Transactional
    public LevelConfig updateLevel(Long levelId, LevelUpdateDTO dto) {
        LevelConfig level = levelConfigRepository.findById(levelId)
                .orElseThrow(() -> new RuntimeException("关卡不存在"));
        
        if (dto.getTheme() != null) level.setTheme(dto.getTheme());
        if (dto.getTitle() != null) level.setTitle(dto.getTitle());
        if (dto.getDescription() != null) level.setDescription(dto.getDescription());
        if (dto.getDifficulty() != null) level.setDifficulty(dto.getDifficulty());
        if (dto.getStaminaCost() != null) level.setStaminaCost(dto.getStaminaCost());
        if (dto.getPassScore() != null) level.setPassScore(dto.getPassScore());
        if (dto.getMaxScore() != null) level.setMaxScore(dto.getMaxScore());
        if (dto.getExperienceReward() != null) level.setExperienceReward(dto.getExperienceReward());
        if (dto.getCoinReward() != null) level.setCoinReward(dto.getCoinReward());
        if (dto.getGameConfig() != null) level.setGameConfig(dto.getGameConfig());
        if (dto.getPrerequisites() != null) level.setPrerequisites(dto.getPrerequisites());
        
        return levelConfigRepository.save(level);
    }
    
    @Transactional
    public void deleteLevel(Long levelId) {
        levelConfigRepository.deleteById(levelId);
    }
}
