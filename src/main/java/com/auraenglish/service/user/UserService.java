package com.auraenglish.service.user;

import com.auraenglish.dto.LoginRequest;
import com.auraenglish.dto.RegisterRequest;
import com.auraenglish.entity.User;
import com.auraenglish.entity.UserProfile;
import com.auraenglish.repository.UserRepository;
import com.auraenglish.repository.UserProfileRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.scheduling.annotation.Async;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;

@Service
public class UserService {
    
    private static final Logger log = LoggerFactory.getLogger(UserService.class);
    
    private final UserRepository userRepository;
    private final UserProfileRepository userProfileRepository;
    private final PasswordEncoder passwordEncoder;
    
    public UserService(UserRepository userRepository, UserProfileRepository userProfileRepository,
                      PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.userProfileRepository = userProfileRepository;
        this.passwordEncoder = passwordEncoder;
    }
    
    @Transactional
    @CacheEvict(value = "userProfiles", key = "#result.userId")
    public User register(RegisterRequest request) {
        if (userRepository.existsByUsername(request.getUsername())) {
            throw new RuntimeException("用户名已存在");
        }
        
        if (request.getEmail() != null && userRepository.existsByEmail(request.getEmail())) {
            throw new RuntimeException("邮箱已被注册");
        }
        
        if (request.getPhone() != null && userRepository.existsByPhone(request.getPhone())) {
            throw new RuntimeException("手机号已被注册");
        }
        
        User user = User.builder()
                .username(request.getUsername())
                .passwordHash(passwordEncoder.encode(request.getPassword()))
                .email(request.getEmail())
                .phone(request.getPhone())
                .nickname(request.getNickname() != null ? request.getNickname() : request.getUsername())
                .schoolStage(request.getSchoolStage())
                .grade(request.getGrade())
                .status("ACTIVE")
                .build();
        
        user = userRepository.save(user);
        
        UserProfile profile = UserProfile.builder()
                .user(user)
                .level(1)
                .experience(0L)
                .stamina(100)
                .maxStamina(100)
                .coin(0)
                .diamond(0)
                .consecutiveDays(0)
                .totalStudyTime(0)
                .totalQuestions(0)
                .correctQuestions(0)
                .currentLevelId(1)
                .build();
        
        userProfileRepository.save(profile);
        
        log.info("User registered successfully: {}", user.getUsername());
        
        return user;
    }
    
    @Transactional
    public User login(LoginRequest request) {
        Optional<User> userOptional = userRepository.findByUsernameOrEmail(request.getUsername());
        
        if (userOptional.isEmpty()) {
            throw new RuntimeException("用户名或密码错误");
        }
        
        User user = userOptional.get();
        
        if (!passwordEncoder.matches(request.getPassword(), user.getPasswordHash())) {
            throw new RuntimeException("用户名或密码错误");
        }
        
        if (!"ACTIVE".equals(user.getStatus())) {
            throw new RuntimeException("账号已被禁用");
        }
        
        user.setLastLoginAt(LocalDateTime.now());
        userRepository.save(user);
        
        log.info("User logged in successfully: {}", user.getUsername());
        
        return user;
    }
    
    @Cacheable(value = "userProfiles", key = "#username")
    public Optional<User> findByUsername(String username) {
        return userRepository.findByUsername(username);
    }
    
    public Optional<User> findByUserId(Long userId) {
        return userRepository.findById(userId);
    }
    
    @Cacheable(value = "userProfiles", key = "#userId")
    public Optional<UserProfile> findProfileByUserId(Long userId) {
        return userProfileRepository.findByUserUserId(userId);
    }
    
    @Transactional
    @CacheEvict(value = "userProfiles", key = "#userId")
    public UserProfile updateStamina(Long userId, Integer staminaChange) {
        UserProfile profile = userProfileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        Integer newStamina = profile.getStamina() + staminaChange;
        if (newStamina < 0) {
            throw new RuntimeException("体力不足");
        }
        if (newStamina > profile.getMaxStamina()) {
            newStamina = profile.getMaxStamina();
        }
        
        profile.setStamina(newStamina);
        return userProfileRepository.save(profile);
    }
    
    @Transactional
    @CacheEvict(value = "userProfiles", key = "#userId")
    public UserProfile addExperience(Long userId, Long experience) {
        UserProfile profile = userProfileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        Long newExperience = profile.getExperience() + experience;
        profile.setExperience(newExperience);
        
        Integer newLevel = (int) Math.floor(Math.sqrt(newExperience / 100.0));
        if (newLevel > profile.getLevel()) {
            profile.setLevel(newLevel);
            log.info("User {} leveled up to {}", userId, newLevel);
        }
        
        return userProfileRepository.save(profile);
    }
    
    @Transactional
    @CacheEvict(value = "userProfiles", key = "#userId")
    public UserProfile addCoin(Long userId, Integer coin) {
        UserProfile profile = userProfileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        profile.setCoin(profile.getCoin() + coin);
        return userProfileRepository.save(profile);
    }
    
    @Async("taskExecutor")
    @Transactional
    public CompletableFuture<Void> batchUpdateStamina(List<Long> userIds, Integer staminaChange) {
        for (Long userId : userIds) {
            try {
                updateStamina(userId, staminaChange);
            } catch (Exception e) {
                log.error("Failed to update stamina for user {}: {}", userId, e.getMessage());
            }
        }
        return CompletableFuture.completedFuture(null);
    }
}
