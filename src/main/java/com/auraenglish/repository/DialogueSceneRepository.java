package com.auraenglish.repository;

import com.auraenglish.entity.DialogueScene;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DialogueSceneRepository extends JpaRepository<DialogueScene, Long> {
    
    Optional<DialogueScene> findBySceneCode(String sceneCode);
    
    List<DialogueScene> findByStage(String stage);
    
    List<DialogueScene> findByCategory(String category);
    
    List<DialogueScene> findByIsActiveTrueOrderByDifficulty();
    
    @Query("SELECT ds FROM DialogueScene ds WHERE ds.stage = :stage AND ds.isActive = true ORDER BY ds.difficulty")
    List<DialogueScene> findActiveByStageOrderByDifficulty(@Param("stage") String stage);
    
    @Query("SELECT DISTINCT ds.category FROM DialogueScene ds WHERE ds.stage = :stage AND ds.isActive = true")
    List<String> findDistinctCategoriesByStage(@Param("stage") String stage);
}
