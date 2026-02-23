package com.auraenglish.service.achievement;

import com.auraenglish.entity.User;
import com.auraenglish.entity.UserProfile;
import com.auraenglish.repository.UserProfileRepository;
import com.auraenglish.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

@Service
public class AchievementService {
    
    private static final Logger log = LoggerFactory.getLogger(AchievementService.class);
    
    private final UserProfileRepository profileRepository;
    private final UserRepository userRepository;
    private final StringRedisTemplate redisTemplate;
    
    private static final String USER_ACHIEVEMENTS_KEY = "user:achievements:";
    
    private static final Map<String, AchievementDefinition> ACHIEVEMENTS = Map.ofEntries(
            Map.entry("first_login", new AchievementDefinition("初次登录", "首次登录系统", 10, 0)),
            Map.entry("first_level", new AchievementDefinition("初出茅庐", "完成第一个关卡", 20, 0)),
            Map.entry("level_10", new AchievementDefinition("小有所成", "累计通过10个关卡", 50, 0)),
            Map.entry("level_50", new AchievementDefinition("学有所成", "累计通过50个关卡", 100, 0)),
            Map.entry("level_100", new AchievementDefinition("学霸养成", "累计通过100个关卡", 200, 0)),
            Map.entry("perfect_score", new AchievementDefinition("完美表现", "获得满分通关", 30, 0)),
            Map.entry("dialogue_master", new AchievementDefinition("对话达人", "完成10次AI对话", 50, 0)),
            Map.entry("speech_master", new AchievementDefinition("口语达人", "完成10次口语评测", 50, 0)),
            Map.entry("essay_master", new AchievementDefinition("写作达人", "完成10次作文批改", 50, 0)),
            Map.entry("consecutive_7", new AchievementDefinition("坚持不懈", "连续学习7天", 70, 0)),
            Map.entry("consecutive_30", new AchievementDefinition("持之以恒", "连续学习30天", 150, 0)),
            Map.entry("vocabulary_100", new AchievementDefinition("词汇小能手", "掌握100个单词", 50, 0)),
            Map.entry("vocabulary_500", new AchievementDefinition("词汇达人", "掌握500个单词", 100, 0)),
            Map.entry("vocabulary_1000", new AchievementDefinition("词汇大师", "掌握1000个单词", 200, 0)),
            Map.entry("level_up_5", new AchievementDefinition("步步高升", "达到5级", 30, 0)),
            Map.entry("level_up_10", new AchievementDefinition("更上一层楼", "达到10级", 50, 0)),
            Map.entry("level_up_20", new AchievementDefinition("登峰造极", "达到20级", 100, 0))
    );
    
    public AchievementService(UserProfileRepository profileRepository, UserRepository userRepository,
                           StringRedisTemplate redisTemplate) {
        this.profileRepository = profileRepository;
        this.userRepository = userRepository;
        this.redisTemplate = redisTemplate;
    }
    
    @Transactional
    public List<Map<String, Object>> checkAndUnlockAchievements(Long userId) {
        List<Map<String, Object>> unlockedAchievements = new ArrayList<>();
        
        UserProfile profile = profileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("用户不存在"));
        
        Set<String> existingAchievements = getUserAchievements(userId);
        
        if (!existingAchievements.contains("first_login")) {
            unlockedAchievements.add(unlockAchievement(userId, "first_login"));
        }
        
        if (!existingAchievements.contains("first_level") && profile.getTotalQuestions() > 0) {
            unlockedAchievements.add(unlockAchievement(userId, "first_level"));
        }
        
        if (!existingAchievements.contains("level_10") && profile.getCurrentLevelId() >= 10) {
            unlockedAchievements.add(unlockAchievement(userId, "level_10"));
        }
        
        if (!existingAchievements.contains("level_50") && profile.getCurrentLevelId() >= 50) {
            unlockedAchievements.add(unlockAchievement(userId, "level_50"));
        }
        
        if (!existingAchievements.contains("level_100") && profile.getCurrentLevelId() >= 100) {
            unlockedAchievements.add(unlockAchievement(userId, "level_100"));
        }
        
        if (!existingAchievements.contains("level_up_5") && profile.getLevel() >= 5) {
            unlockedAchievements.add(unlockAchievement(userId, "level_up_5"));
        }
        
        if (!existingAchievements.contains("level_up_10") && profile.getLevel() >= 10) {
            unlockedAchievements.add(unlockAchievement(userId, "level_up_10"));
        }
        
        if (!existingAchievements.contains("level_up_20") && profile.getLevel() >= 20) {
            unlockedAchievements.add(unlockAchievement(userId, "level_up_20"));
        }
        
        if (!existingAchievements.contains("consecutive_7") && profile.getConsecutiveDays() >= 7) {
            unlockedAchievements.add(unlockAchievement(userId, "consecutive_7"));
        }
        
        if (!existingAchievements.contains("consecutive_30") && profile.getConsecutiveDays() >= 30) {
            unlockedAchievements.add(unlockAchievement(userId, "consecutive_30"));
        }
        
        if (!unlockedAchievements.isEmpty()) {
            log.info("User {} unlocked {} achievements", userId, unlockedAchievements.size());
        }
        
        return unlockedAchievements;
    }
    
    private Map<String, Object> unlockAchievement(Long userId, String achievementCode) {
        redisTemplate.opsForSet().add(USER_ACHIEVEMENTS_KEY + userId, achievementCode);
        
        AchievementDefinition achievement = ACHIEVEMENTS.get(achievementCode);
        
        UserProfile profile = profileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        profile.setDiamond(profile.getDiamond() + achievement.diamondReward);
        profileRepository.save(profile);
        
        Map<String, Object> result = new HashMap<>();
        result.put("code", achievementCode);
        result.put("name", achievement.name);
        result.put("description", achievement.description);
        result.put("diamondReward", achievement.diamondReward);
        result.put("unlockedAt", System.currentTimeMillis());
        
        log.info("User {} unlocked achievement: {}", userId, achievement.name);
        
        return result;
    }
    
    public Set<String> getUserAchievements(Long userId) {
        Set<String> achievements = redisTemplate.opsForSet().members(USER_ACHIEVEMENTS_KEY + userId);
        return achievements != null ? achievements : Collections.emptySet();
    }
    
    public List<Map<String, Object>> getAllAchievementsWithStatus(Long userId) {
        Set<String> userAchievements = getUserAchievements(userId);
        
        List<Map<String, Object>> allAchievements = new ArrayList<>();
        
        for (Map.Entry<String, AchievementDefinition> entry : ACHIEVEMENTS.entrySet()) {
            String code = entry.getKey();
            AchievementDefinition def = entry.getValue();
            
            Map<String, Object> achievement = new HashMap<>();
            achievement.put("code", code);
            achievement.put("name", def.name);
            achievement.put("description", def.description);
            achievement.put("diamondReward", def.diamondReward);
            achievement.put("isUnlocked", userAchievements.contains(code));
            
            allAchievements.add(achievement);
        }
        
        return allAchievements;
    }
    
    public Integer getTotalDiamondRewards(Long userId) {
        Set<String> userAchievements = getUserAchievements(userId);
        
        return userAchievements.stream()
                .mapToInt(code -> ACHIEVEMENTS.get(code).diamondReward)
                .sum();
    }
    
    public Integer getAchievementCount(Long userId) {
        return getUserAchievements(userId).size();
    }
    
    private static class AchievementDefinition {
        String name;
        String description;
        int diamondReward;
        int coinReward;
        
        AchievementDefinition(String name, String description, int diamondReward, int coinReward) {
            this.name = name;
            this.description = description;
            this.diamondReward = diamondReward;
            this.coinReward = coinReward;
        }
    }
}
