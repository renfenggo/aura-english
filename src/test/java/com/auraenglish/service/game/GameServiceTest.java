package com.auraenglish.service.game;

import com.auraenglish.dto.CompleteLevelRequest;
import com.auraenglish.dto.SubmitAnswerRequest;
import com.auraenglish.entity.LevelConfig;
import com.auraenglish.entity.Question;
import com.auraenglish.entity.UserLevelRecord;
import com.auraenglish.entity.UserProfile;
import com.auraenglish.repository.LevelConfigRepository;
import com.auraenglish.repository.QuestionRepository;
import com.auraenglish.repository.UserLevelRecordRepository;
import com.auraenglish.repository.UserProfileRepository;
import com.auraenglish.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.*;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class GameServiceTest {
    
    @Mock
    private LevelConfigRepository levelConfigRepository;
    
    @Mock
    private QuestionRepository questionRepository;
    
    @Mock
    private UserLevelRecordRepository userLevelRecordRepository;
    
    @Mock
    private UserRepository userRepository;
    
    @Mock
    private UserProfileRepository userProfileRepository;
    
    @InjectMocks
    private GameService gameService;
    
    private LevelConfig testLevel;
    private Question testQuestion;
    private UserLevelRecord testRecord;
    private UserProfile testProfile;
    
    @BeforeEach
    void setUp() {
        testLevel = LevelConfig.builder()
                .levelId(1L)
                .levelNumber(1)
                .stage("PRIMARY")
                .title("Test Level")
                .levelType("VOCABULARY")
                .staminaCost(5)
                .passScore(new BigDecimal("60.00"))
                .experienceReward(10)
                .coinReward(5)
                .build();
        
        testQuestion = Question.builder()
                .questionId(1L)
                .questionType("SINGLE_CHOICE")
                .stage("PRIMARY")
                .content("Test question")
                .answer("B")
                .analysis("Test analysis")
                .build();
        
        testRecord = UserLevelRecord.builder()
                .recordId(1L)
                .userId(1L)
                .levelId(1L)
                .status("IN_PROGRESS")
                .attempts(1)
                .build();
        
        testProfile = UserProfile.builder()
                .profileId(1L)
                .level(1)
                .experience(0L)
                .stamina(100)
                .maxStamina(100)
                .coin(0)
                .diamond(0)
                .build();
    }
    
    @Test
    void getLevelsByStage_Success() {
        List<LevelConfig> levels = Arrays.asList(testLevel);
        when(levelConfigRepository.findByStageOrderByLevelNumber("PRIMARY")).thenReturn(levels);
        
        List<LevelConfig> result = gameService.getLevelsByStage("PRIMARY");
        
        assertNotNull(result);
        assertEquals(1, result.size());
        assertEquals("Test Level", result.get(0).getTitle());
    }
    
    @Test
    void getLevelById_Success() {
        when(levelConfigRepository.findById(1L)).thenReturn(Optional.of(testLevel));
        
        LevelConfig result = gameService.getLevelById(1L);
        
        assertNotNull(result);
        assertEquals("Test Level", result.getTitle());
    }
    
    @Test
    void getLevelById_NotFound_ThrowsException() {
        when(levelConfigRepository.findById(999L)).thenReturn(Optional.empty());
        
        assertThrows(RuntimeException.class, () -> gameService.getLevelById(999L));
    }
    
    @Test
    void submitAnswer_CorrectAnswer() {
        SubmitAnswerRequest request = new SubmitAnswerRequest();
        request.setQuestionId(1L);
        request.setUserAnswer("B");
        
        when(questionRepository.findById(1L)).thenReturn(Optional.of(testQuestion));
        
        Map<String, Object> result = gameService.submitAnswer(1L, request);
        
        assertNotNull(result);
        assertTrue((Boolean) result.get("isCorrect"));
        assertEquals(10, result.get("points"));
    }
    
    @Test
    void submitAnswer_WrongAnswer() {
        SubmitAnswerRequest request = new SubmitAnswerRequest();
        request.setQuestionId(1L);
        request.setUserAnswer("A");
        
        when(questionRepository.findById(1L)).thenReturn(Optional.of(testQuestion));
        
        Map<String, Object> result = gameService.submitAnswer(1L, request);
        
        assertNotNull(result);
        assertFalse((Boolean) result.get("isCorrect"));
        assertEquals(0, result.get("points"));
        assertEquals("B", result.get("correctAnswer"));
    }
    
    @Test
    void completeLevel_PassLevel() {
        CompleteLevelRequest request = new CompleteLevelRequest();
        request.setLevelId(1L);
        request.setTotalTime(120);
        
        CompleteLevelRequest.AnswerRecord answer = new CompleteLevelRequest.AnswerRecord();
        answer.setQuestionId(1L);
        answer.setIsCorrect(true);
        request.setAnswers(Arrays.asList(answer));
        
        List<Question> questions = Arrays.asList(testQuestion);
        
        when(levelConfigRepository.findById(1L)).thenReturn(Optional.of(testLevel));
        when(questionRepository.findByStageOrderByQuestionId("PRIMARY")).thenReturn(questions);
        when(userLevelRecordRepository.findByUserIdAndLevelId(1L, 1L)).thenReturn(Optional.of(testRecord));
        when(userLevelRecordRepository.save(any(UserLevelRecord.class))).thenReturn(testRecord);
        when(userProfileRepository.findByUserUserId(1L)).thenReturn(Optional.of(testProfile));
        when(userProfileRepository.save(any(UserProfile.class))).thenReturn(testProfile);
        
        Map<String, Object> result = gameService.completeLevel(1L, request);
        
        assertNotNull(result);
        assertEquals("PERFECT", result.get("status"));
        assertEquals(3, result.get("stars"));
        assertTrue((Boolean) result.get("isFirstPass"));
    }
    
    @Test
    void startLevel_InsufficientStamina_ThrowsException() {
        testProfile.setStamina(3);
        
        when(levelConfigRepository.findById(1L)).thenReturn(Optional.of(testLevel));
        when(userProfileRepository.findByUserUserId(1L)).thenReturn(Optional.of(testProfile));
        
        assertThrows(RuntimeException.class, () -> gameService.startLevel(1L, 1L));
    }
    
    @Test
    void getUserProgress_Success() {
        List<UserLevelRecord> records = Arrays.asList(testRecord);
        
        when(userLevelRecordRepository.findByUserIdOrderByLevelId(1L)).thenReturn(records);
        when(levelConfigRepository.count()).thenReturn(10L);
        when(userLevelRecordRepository.countPassedLevelsByUserId(1L)).thenReturn(5);
        when(userLevelRecordRepository.sumStarsByUserId(1L)).thenReturn(Optional.of(12));
        
        var result = gameService.getUserProgress(1L);
        
        assertNotNull(result);
        assertEquals(10, result.getTotalLevels());
        assertEquals(5, result.getCompletedLevels());
        assertEquals(12, result.getTotalStars());
    }
}
