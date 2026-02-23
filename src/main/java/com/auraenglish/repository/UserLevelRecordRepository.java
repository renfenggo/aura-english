package com.auraenglish.repository;

import com.auraenglish.entity.UserLevelRecord;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserLevelRecordRepository extends JpaRepository<UserLevelRecord, Long> {
    
    Optional<UserLevelRecord> findByUserIdAndLevelId(Long userId, Long levelId);
    
    List<UserLevelRecord> findByUserIdOrderByLevelId(Long userId);
    
    List<UserLevelRecord> findByUserIdAndStatusOrderByLevelId(Long userId, String status);
    
    @Query("SELECT ulr FROM UserLevelRecord ulr WHERE ulr.userId = :userId AND ulr.status IN ('PASSED', 'PERFECT')")
    List<UserLevelRecord> findPassedLevelsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT COUNT(ulr) FROM UserLevelRecord ulr WHERE ulr.userId = :userId AND ulr.status IN ('PASSED', 'PERFECT')")
    Integer countPassedLevelsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT SUM(ulr.stars) FROM UserLevelRecord ulr WHERE ulr.userId = :userId")
    Optional<Integer> sumStarsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT ulr FROM UserLevelRecord ulr WHERE ulr.userId = :userId AND ulr.levelId IN :levelIds")
    List<UserLevelRecord> findByUserIdAndLevelIdIn(@Param("userId") Long userId, 
                                                    @Param("levelIds") List<Long> levelIds);
    
    @Query("SELECT ulr FROM UserLevelRecord ulr WHERE ulr.userId = :userId AND ulr.status IN ('PASSED', 'PERFECT') ORDER BY ulr.levelId")
    List<UserLevelRecord> findPassedLevelsByUserIdOptimized(@Param("userId") Long userId);
    
    @Query("SELECT COUNT(ulr) FROM UserLevelRecord ulr WHERE ulr.userId = :userId AND ulr.status = 'PERFECT'")
    Integer countPerfectLevelsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT AVG(ulr.bestScore) FROM UserLevelRecord ulr WHERE ulr.userId = :userId AND ulr.status IN ('PASSED', 'PERFECT')")
    Optional<Double> averageScoreByUserId(@Param("userId") Long userId);
    
    @Query("SELECT MAX(ulr.bestScore) FROM UserLevelRecord ulr WHERE ulr.userId = :userId")
    Optional<Double> maxScoreByUserId(@Param("userId") Long userId);
    
    @Query("SELECT ulr FROM UserLevelRecord ulr WHERE ulr.userId = :userId ORDER BY ulr.lastPlayAt DESC LIMIT :limit")
    List<UserLevelRecord> findRecentByUserId(@Param("userId") Long userId, @Param("limit") int limit);
    
    @Modifying
    @Query("UPDATE UserLevelRecord ulr SET ulr.attempts = ulr.attempts + 1 WHERE ulr.userId = :userId AND ulr.levelId = :levelId")
    void incrementAttempts(@Param("userId") Long userId, @Param("levelId") Long levelId);
    
    @Query("SELECT COUNT(DISTINCT ulr.levelId) FROM UserLevelRecord ulr WHERE ulr.userId = :userId")
    Long countDistinctLevelsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT ulr.levelId FROM UserLevelRecord ulr WHERE ulr.userId = :userId AND ulr.status IN ('PASSED', 'PERFECT')")
    List<Long> findPassedLevelIdsByUserId(@Param("userId") Long userId);
}
