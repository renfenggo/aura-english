package com.auraenglish.repository;

import com.auraenglish.entity.UserProfile;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserProfileRepository extends JpaRepository<UserProfile, Long> {
    
    Optional<UserProfile> findByUserUserId(Long userId);
    
    @Query("SELECT up FROM UserProfile up JOIN FETCH up.user WHERE up.user.userId = :userId")
    Optional<UserProfile> findByUserIdWithUser(@Param("userId") Long userId);
    
    @Query("SELECT up.level FROM UserProfile up WHERE up.user.userId = :userId")
    Optional<Integer> findLevelByUserId(@Param("userId") Long userId);
}
