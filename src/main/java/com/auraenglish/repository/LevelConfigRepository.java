package com.auraenglish.repository;

import com.auraenglish.entity.LevelConfig;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface LevelConfigRepository extends JpaRepository<LevelConfig, Long> {
    
    Optional<LevelConfig> findByLevelNumber(Integer levelNumber);
    
    List<LevelConfig> findByStageOrderByLevelNumber(String stage);
    
    List<LevelConfig> findByLevelTypeOrderByLevelNumber(String levelType);
    
    @Query("SELECT lc FROM LevelConfig lc WHERE lc.stage = :stage AND lc.levelNumber BETWEEN :start AND :end ORDER BY lc.levelNumber")
    List<LevelConfig> findByStageAndLevelNumberBetween(@Param("stage") String stage, 
                                                        @Param("start") Integer start, 
                                                        @Param("end") Integer end);
    
    @Query("SELECT MAX(lc.levelNumber) FROM LevelConfig lc WHERE lc.stage = :stage")
    Optional<Integer> findMaxLevelNumberByStage(@Param("stage") String stage);
    
    @Query("SELECT COUNT(lc) FROM LevelConfig lc WHERE lc.stage = :stage")
    Long countByStage(@Param("stage") String stage);
    
    List<LevelConfig> findByGradeOrderByLevelNumber(Integer grade);
}
