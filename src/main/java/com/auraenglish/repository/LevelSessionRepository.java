package com.auraenglish.repository;

import com.auraenglish.entity.LevelSession;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface LevelSessionRepository extends JpaRepository<LevelSession, Long> {
    
    List<LevelSession> findByUserIdOrderByCreatedAtDesc(Long userId);
    
    List<LevelSession> findByUserIdAndLevelIdOrderByCreatedAtDesc(Long userId, Long levelId);
    
    Optional<LevelSession> findFirstByUserIdAndLevelIdOrderByCreatedAtDesc(Long userId, Long levelId);
    
    List<LevelSession> findByUserIdAndSessionStatus(Long userId, String sessionStatus);
    
    @Query("SELECT ls FROM LevelSession ls WHERE ls.userId = :userId AND ls.isPassed = true ORDER BY ls.createdAt DESC")
    List<LevelSession> findPassedSessionsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT ls FROM LevelSession ls WHERE ls.userId = :userId AND ls.isPassed = false ORDER BY ls.createdAt DESC")
    List<LevelSession> findFailedSessionsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT COUNT(ls) FROM LevelSession ls WHERE ls.userId = :userId AND ls.levelId = :levelId")
    Integer countAttemptsByUserIdAndLevelId(@Param("userId") Long userId, @Param("levelId") Long levelId);
    
    @Query("SELECT COUNT(DISTINCT ls.levelId) FROM LevelSession ls WHERE ls.userId = :userId AND ls.isPassed = true")
    Integer countPassedLevelsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT AVG(ls.score) FROM LevelSession ls WHERE ls.userId = :userId AND ls.isPassed = true")
    Optional<Double> averageScoreByUserId(@Param("userId") Long userId);
    
    @Query("SELECT SUM(ls.correctAnswers) FROM LevelSession ls WHERE ls.userId = :userId")
    Optional<Integer> sumCorrectAnswersByUserId(@Param("userId") Long userId);
    
    @Query("SELECT ls FROM LevelSession ls WHERE ls.userId = :userId AND ls.wrongAnswers > 0 ORDER BY ls.createdAt DESC")
    List<LevelSession> findSessionsWithWrongAnswers(@Param("userId") Long userId);
    
    @Query("SELECT ls FROM LevelSession ls WHERE ls.userId = :userId AND ls.createdAt BETWEEN :startDate AND :endDate ORDER BY ls.createdAt DESC")
    List<LevelSession> findByUserIdAndDateRange(@Param("userId") Long userId, 
                                                 @Param("startDate") LocalDateTime startDate,
                                                 @Param("endDate") LocalDateTime endDate);
    
    @Query("SELECT ls FROM LevelSession ls WHERE ls.userId = :userId AND ls.stage = :stage ORDER BY ls.createdAt DESC")
    List<LevelSession> findByUserIdAndStage(@Param("userId") Long userId, @Param("stage") String stage);
    
    @Query("SELECT COUNT(ls) FROM LevelSession ls WHERE ls.userId = :userId AND ls.stars = 3")
    Integer countPerfectSessionsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT ls FROM LevelSession ls WHERE ls.userId = :userId ORDER BY ls.score DESC")
    List<LevelSession> findTopScoresByUserId(@Param("userId") Long userId);
    
    @Query(value = "SELECT * FROM level_sessions WHERE user_id = :userId AND wrong_questions IS NOT NULL AND wrong_questions != '[]' ORDER BY created_at DESC", nativeQuery = true)
    List<LevelSession> findSessionsWithWrongQuestions(@Param("userId") Long userId);
}
