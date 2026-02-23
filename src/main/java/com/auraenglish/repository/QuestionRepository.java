package com.auraenglish.repository;

import com.auraenglish.entity.Question;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface QuestionRepository extends JpaRepository<Question, Long> {
    
    List<Question> findByStageOrderByQuestionId(String stage);
    
    List<Question> findByStageAndQuestionTypeOrderByQuestionId(String stage, String questionType);
    
    @Query("SELECT DISTINCT q.questionType FROM Question q WHERE q.stage = :stage")
    List<String> findDistinctQuestionTypesByStage(@Param("stage") String stage);
    
    List<Question> findByStatusOrderByQuestionId(String status);
    
    @Query("SELECT q FROM Question q WHERE q.stage = :stage AND q.status = 'ACTIVE' ORDER BY q.questionId")
    List<Question> findActiveByStage(@Param("stage") String stage);
    
    @Query("SELECT q FROM Question q WHERE q.stage = :stage AND q.questionType = :type AND q.status = 'ACTIVE'")
    List<Question> findActiveByStageAndType(@Param("stage") String stage, @Param("type") String type);
    
    @Query("SELECT q FROM Question q WHERE q.stage = :stage ORDER BY RANDOM() LIMIT :limit")
    List<Question> findRandomByStage(@Param("stage") String stage, @Param("limit") int limit);
    
    @Query("SELECT q FROM Question q WHERE q.stage = :stage AND q.difficulty = :difficulty ORDER BY RANDOM() LIMIT :limit")
    List<Question> findRandomByStageAndDifficulty(@Param("stage") String stage, 
                                                   @Param("difficulty") Integer difficulty,
                                                   @Param("limit") int limit);
    
    Page<Question> findByStage(String stage, Pageable pageable);
    
    @Modifying
    @Query("UPDATE Question q SET q.useCount = q.useCount + 1 WHERE q.questionId = :id")
    void incrementUseCount(@Param("id") Long id);
    
    @Modifying
    @Query("UPDATE Question q SET q.correctCount = q.correctCount + 1 WHERE q.questionId = :id")
    void incrementCorrectCount(@Param("id") Long id);
    
    @Query("SELECT COUNT(q) FROM Question q WHERE q.stage = :stage AND q.status = 'ACTIVE'")
    Long countActiveByStage(@Param("stage") String stage);
}
