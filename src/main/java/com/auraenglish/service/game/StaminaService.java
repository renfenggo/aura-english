package com.auraenglish.service.game;

import com.auraenglish.entity.UserProfile;
import com.auraenglish.repository.UserProfileRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class StaminaService {
    
    private static final Logger log = LoggerFactory.getLogger(StaminaService.class);
    
    private final UserProfileRepository profileRepository;
    
    @Value("${stamina.max-value:100}")
    private Integer maxStamina;
    
    @Value("${stamina.recovery-rate:1}")
    private Integer recoveryRate;
    
    @Value("${stamina.min-required:10}")
    private Integer minRequired;
    
    private final ConcurrentHashMap<Long, LocalDateTime> lastRecoveryTime = new ConcurrentHashMap<>();
    
    public StaminaService(UserProfileRepository profileRepository) {
        this.profileRepository = profileRepository;
    }
    
    @Scheduled(fixedRateString = "${stamina.recovery-interval:60000}")
    @Transactional
    public void recoverStaminaForAllUsers() {
        log.debug("Starting stamina recovery task...");
        
        List<UserProfile> profiles = profileRepository.findAll();
        
        for (UserProfile profile : profiles) {
            try {
                recoverStamina(profile);
            } catch (Exception e) {
                log.error("Failed to recover stamina for user {}: {}", 
                         profile.getUser().getUserId(), e.getMessage());
            }
        }
        
        log.debug("Stamina recovery task completed. Processed {} users.", profiles.size());
    }
    
    @Transactional
    public void recoverStamina(UserProfile profile) {
        if (profile.getStamina() >= maxStamina) {
            return;
        }
        
        int newStamina = Math.min(profile.getStamina() + recoveryRate, maxStamina);
        profile.setStamina(newStamina);
        profileRepository.save(profile);
        
        lastRecoveryTime.put(profile.getUser().getUserId(), LocalDateTime.now());
    }
    
    @Transactional
    public boolean consumeStamina(Long userId, Integer amount) {
        UserProfile profile = profileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        if (profile.getStamina() < amount) {
            return false;
        }
        
        profile.setStamina(profile.getStamina() - amount);
        profileRepository.save(profile);
        
        return true;
    }
    
    @Transactional
    public void addStamina(Long userId, Integer amount) {
        UserProfile profile = profileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        int newStamina = Math.min(profile.getStamina() + amount, maxStamina);
        profile.setStamina(newStamina);
        profileRepository.save(profile);
    }
    
    public boolean hasEnoughStamina(Long userId, Integer required) {
        UserProfile profile = profileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        return profile.getStamina() >= required;
    }
    
    public boolean canStartLevel(Long userId) {
        return hasEnoughStamina(userId, minRequired);
    }
    
    public Integer getCurrentStamina(Long userId) {
        UserProfile profile = profileRepository.findByUserUserId(userId)
                .orElseThrow(() -> new RuntimeException("用户画像不存在"));
        
        return profile.getStamina();
    }
    
    public Integer getMaxStamina() {
        return maxStamina;
    }
    
    public Integer getMinRequired() {
        return minRequired;
    }
}