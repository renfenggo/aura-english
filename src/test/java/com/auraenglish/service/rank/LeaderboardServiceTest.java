package com.auraenglish.service.rank;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.ZSetOperations;

import java.util.*;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class LeaderboardServiceTest {
    
    @Mock
    private StringRedisTemplate redisTemplate;
    
    @Mock
    private ZSetOperations<String, String> zSetOperations;
    
    @InjectMocks
    private LeaderboardService leaderboardService;
    
    @Test
    void updateLevelLeaderboard_Success() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        leaderboardService.updateLevelLeaderboard(1L, 10);
        
        verify(zSetOperations, times(1)).add(eq("leaderboard:level"), eq("1"), eq(10.0));
    }
    
    @Test
    void updateExperienceLeaderboard_Success() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        leaderboardService.updateExperienceLeaderboard(1L, 1000L);
        
        verify(zSetOperations, times(1)).add(eq("leaderboard:experience"), eq("1"), eq(1000.0));
    }
    
    @Test
    void updateStarsLeaderboard_Success() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        leaderboardService.updateStarsLeaderboard(1L, 50);
        
        verify(zSetOperations, times(1)).add(eq("leaderboard:stars"), eq("1"), eq(50.0));
    }
    
    @Test
    void updateWeeklyScore_Success() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        leaderboardService.updateWeeklyScore(1L, 95.5);
        
        verify(zSetOperations, times(1)).incrementScore(eq("leaderboard:weekly_score"), eq("1"), eq(95.5));
    }
    
    @Test
    void getLevelLeaderboard_Success() {
        Set<ZSetOperations.TypedTuple<String>> mockTuples = new LinkedHashSet<>();
        mockTuples.add(new ZSetOperations.TypedTuple<String>() {
            @Override
            public String getValue() {
                return "1";
            }
            
            @Override
            public Double getScore() {
                return 10.0;
            }
            
            @Override
            public int compareTo(ZSetOperations.TypedTuple<String> o) {
                return 0;
            }
        });
        
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        when(zSetOperations.reverseRangeWithScores("leaderboard:level", 0, 9)).thenReturn(mockTuples);
        
        List<Map<String, Object>> result = leaderboardService.getLevelLeaderboard(10);
        
        assertNotNull(result);
        assertEquals(1, result.size());
        assertEquals(1, result.get(0).get("rank"));
        assertEquals(1L, result.get(0).get("userId"));
        assertEquals(10.0, result.get(0).get("score"));
    }
    
    @Test
    void getUserRank_Success() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        when(zSetOperations.reverseRank("leaderboard:level", "1")).thenReturn(4L);
        
        Integer rank = leaderboardService.getUserRank(1L, "level");
        
        assertNotNull(rank);
        assertEquals(5, rank);
    }
    
    @Test
    void getUserRank_NotInLeaderboard() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        when(zSetOperations.reverseRank("leaderboard:level", "999")).thenReturn(null);
        
        Integer rank = leaderboardService.getUserRank(999L, "level");
        
        assertNull(rank);
    }
    
    @Test
    void getUserScore_Success() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        when(zSetOperations.score("leaderboard:level", "1")).thenReturn(10.0);
        
        Double score = leaderboardService.getUserScore(1L, "level");
        
        assertNotNull(score);
        assertEquals(10.0, score);
    }
    
    @Test
    void getUserRankInfo_Success() {
        when(redisTemplate.opsForZSet()).thenReturn(zSetOperations);
        when(zSetOperations.reverseRank("leaderboard:level", "1")).thenReturn(4L);
        when(zSetOperations.score("leaderboard:level", "1")).thenReturn(10.0);
        when(zSetOperations.reverseRank("leaderboard:experience", "1")).thenReturn(2L);
        when(zSetOperations.score("leaderboard:experience", "1")).thenReturn(1000.0);
        when(zSetOperations.reverseRank("leaderboard:stars", "1")).thenReturn(1L);
        when(zSetOperations.score("leaderboard:stars", "1")).thenReturn(50.0);
        when(zSetOperations.reverseRank("leaderboard:weekly_score", "1")).thenReturn(0L);
        when(zSetOperations.score("leaderboard:weekly_score", "1")).thenReturn(95.5);
        
        Map<String, Object> rankInfo = leaderboardService.getUserRankInfo(1L);
        
        assertNotNull(rankInfo);
        assertEquals(5, rankInfo.get("levelRank"));
        assertEquals(10.0, rankInfo.get("levelScore"));
        assertEquals(3, rankInfo.get("experienceRank"));
        assertEquals(1000.0, rankInfo.get("experienceScore"));
    }
    
    @Test
    void resetWeeklyLeaderboard_Success() {
        leaderboardService.resetWeeklyLeaderboard();
        
        verify(redisTemplate, times(1)).delete("leaderboard:weekly_score");
    }
}
