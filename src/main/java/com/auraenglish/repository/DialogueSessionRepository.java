package com.auraenglish.repository;

import com.auraenglish.entity.DialogueSession;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DialogueSessionRepository extends JpaRepository<DialogueSession, Long> {
    
    List<DialogueSession> findByUserIdOrderByCreatedAtDesc(Long userId);
    
    List<DialogueSession> findByUserIdAndStatus(Long userId, String status);
    
    Optional<DialogueSession> findByUserIdAndSceneIdAndStatus(Long userId, Long sceneId, String status);
    
    @Query("SELECT ds FROM DialogueSession ds WHERE ds.userId = :userId AND ds.status = 'ACTIVE' ORDER BY ds.createdAt DESC")
    List<DialogueSession> findActiveSessionsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT COUNT(ds) FROM DialogueSession ds WHERE ds.userId = :userId")
    Integer countByUserId(@Param("userId") Long userId);
    
    @Query("SELECT AVG(ds.totalScore) FROM DialogueSession ds WHERE ds.userId = :userId AND ds.status = 'COMPLETED'")
    Optional<Double> findAverageScoreByUserId(@Param("userId") Long userId);
}
