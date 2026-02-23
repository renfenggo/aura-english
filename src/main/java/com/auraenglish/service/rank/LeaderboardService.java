package com.auraenglish.service.rank;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.ZSetOperations;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class LeaderboardService {
    
    private static final Logger log = LoggerFactory.getLogger(LeaderboardService.class);
    
    private final StringRedisTemplate redisTemplate;
    
    private static final String LEVEL_LEADERBOARD = "leaderboard:level";
    private static final String EXPERIENCE_LEADERBOARD = "leaderboard:experience";
    private static final String STARS_LEADERBOARD = "leaderboard:stars";
    private static final String WEEKLY_SCORE_LEADERBOARD = "leaderboard:weekly_score";
    
    public LeaderboardService(StringRedisTemplate redisTemplate) {
        this.redisTemplate = redisTemplate;
    }
    
    @Async("taskExecutor")
    public void updateLevelLeaderboard(Long userId, Integer level) {
        redisTemplate.opsForZSet().add(LEVEL_LEADERBOARD, userId.toString(), level.doubleValue());
        log.debug("Updated level leaderboard for user {}: {}", userId, level);
    }
    
    @Async("taskExecutor")
    public void updateExperienceLeaderboard(Long userId, Long experience) {
        redisTemplate.opsForZSet().add(EXPERIENCE_LEADERBOARD, userId.toString(), experience.doubleValue());
        log.debug("Updated experience leaderboard for user {}: {}", userId, experience);
    }
    
    @Async("taskExecutor")
    public void updateStarsLeaderboard(Long userId, Integer stars) {
        redisTemplate.opsForZSet().add(STARS_LEADERBOARD, userId.toString(), stars.doubleValue());
        log.debug("Updated stars leaderboard for user {}: {}", userId, stars);
    }
    
    @Async("taskExecutor")
    public void updateWeeklyScore(Long userId, Double score) {
        redisTemplate.opsForZSet().incrementScore(WEEKLY_SCORE_LEADERBOARD, userId.toString(), score);
        log.debug("Updated weekly score for user {}: {}", userId, score);
    }
    
    @Cacheable(value = "leaderboards", key = "'level:' + #limit")
    public List<Map<String, Object>> getLevelLeaderboard(int limit) {
        return getLeaderboard(LEVEL_LEADERBOARD, limit);
    }
    
    @Cacheable(value = "leaderboards", key = "'experience:' + #limit")
    public List<Map<String, Object>> getExperienceLeaderboard(int limit) {
        return getLeaderboard(EXPERIENCE_LEADERBOARD, limit);
    }
    
    @Cacheable(value = "leaderboards", key = "'stars:' + #limit")
    public List<Map<String, Object>> getStarsLeaderboard(int limit) {
        return getLeaderboard(STARS_LEADERBOARD, limit);
    }
    
    @Cacheable(value = "leaderboards", key = "'weekly:' + #limit")
    public List<Map<String, Object>> getWeeklyScoreLeaderboard(int limit) {
        return getLeaderboard(WEEKLY_SCORE_LEADERBOARD, limit);
    }
    
    private List<Map<String, Object>> getLeaderboard(String key, int limit) {
        Set<ZSetOperations.TypedTuple<String>> tuples = redisTemplate.opsForZSet()
                .reverseRangeWithScores(key, 0, limit - 1);
        
        List<Map<String, Object>> leaderboard = new ArrayList<>();
        int rank = 1;
        
        if (tuples != null) {
            for (ZSetOperations.TypedTuple<String> tuple : tuples) {
                Map<String, Object> entry = new HashMap<>();
                entry.put("rank", rank++);
                entry.put("userId", Long.parseLong(tuple.getValue()));
                entry.put("score", tuple.getScore());
                leaderboard.add(entry);
            }
        }
        
        return leaderboard;
    }
    
    public Integer getUserRank(Long userId, String leaderboardType) {
        String key = getLeaderboardKey(leaderboardType);
        Long rank = redisTemplate.opsForZSet().reverseRank(key, userId.toString());
        return rank != null ? rank.intValue() + 1 : null;
    }
    
    public Double getUserScore(Long userId, String leaderboardType) {
        String key = getLeaderboardKey(leaderboardType);
        return redisTemplate.opsForZSet().score(key, userId.toString());
    }
    
    public Map<String, Object> getUserRankInfo(Long userId) {
        Map<String, Object> rankInfo = new HashMap<>();
        
        rankInfo.put("levelRank", getUserRank(userId, "level"));
        rankInfo.put("levelScore", getUserScore(userId, "level"));
        
        rankInfo.put("experienceRank", getUserRank(userId, "experience"));
        rankInfo.put("experienceScore", getUserScore(userId, "experience"));
        
        rankInfo.put("starsRank", getUserRank(userId, "stars"));
        rankInfo.put("starsScore", getUserScore(userId, "stars"));
        
        rankInfo.put("weeklyRank", getUserRank(userId, "weekly_score"));
        rankInfo.put("weeklyScore", getUserScore(userId, "weekly_score"));
        
        return rankInfo;
    }
    
    public void resetWeeklyLeaderboard() {
        redisTemplate.delete(WEEKLY_SCORE_LEADERBOARD);
        log.info("Weekly leaderboard reset");
    }
    
    public List<Map<String, Object>> getLeaderboardAroundUser(Long userId, String leaderboardType, int range) {
        String key = getLeaderboardKey(leaderboardType);
        Long userRank = redisTemplate.opsForZSet().reverseRank(key, userId.toString());
        
        if (userRank == null) {
            return Collections.emptyList();
        }
        
        long start = Math.max(0, userRank - range);
        long end = userRank + range;
        
        Set<ZSetOperations.TypedTuple<String>> tuples = redisTemplate.opsForZSet()
                .reverseRangeWithScores(key, start, end);
        
        List<Map<String, Object>> leaderboard = new ArrayList<>();
        int rank = (int) start + 1;
        
        if (tuples != null) {
            for (ZSetOperations.TypedTuple<String> tuple : tuples) {
                Map<String, Object> entry = new HashMap<>();
                entry.put("rank", rank++);
                entry.put("userId", Long.parseLong(tuple.getValue()));
                entry.put("score", tuple.getScore());
                entry.put("isCurrentUser", tuple.getValue().equals(userId.toString()));
                leaderboard.add(entry);
            }
        }
        
        return leaderboard;
    }
    
    private String getLeaderboardKey(String type) {
        return switch (type) {
            case "level" -> LEVEL_LEADERBOARD;
            case "experience" -> EXPERIENCE_LEADERBOARD;
            case "stars" -> STARS_LEADERBOARD;
            case "weekly_score" -> WEEKLY_SCORE_LEADERBOARD;
            default -> throw new IllegalArgumentException("Unknown leaderboard type: " + type);
        };
    }
}
