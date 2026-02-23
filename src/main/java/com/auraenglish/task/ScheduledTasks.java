package com.auraenglish.task;

import com.auraenglish.repository.UserProfileRepository;
import com.auraenglish.service.rank.LeaderboardService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class ScheduledTasks {
    
    private static final Logger log = LoggerFactory.getLogger(ScheduledTasks.class);
    
    private final UserProfileRepository profileRepository;
    private final LeaderboardService leaderboardService;
    
    public ScheduledTasks(UserProfileRepository profileRepository, LeaderboardService leaderboardService) {
        this.profileRepository = profileRepository;
        this.leaderboardService = leaderboardService;
    }
    
    @Scheduled(fixedRate = 300000)
    public void recoverStamina() {
        log.info("Starting stamina recovery task...");
        
        profileRepository.findAll().forEach(profile -> {
            if (profile.getStamina() < profile.getMaxStamina()) {
                int newStamina = Math.min(profile.getStamina() + 1, profile.getMaxStamina());
                profile.setStamina(newStamina);
                profileRepository.save(profile);
            }
        });
        
        log.info("Stamina recovery task completed");
    }
    
    @Scheduled(cron = "0 0 0 ? * MON")
    public void resetWeeklyLeaderboard() {
        log.info("Resetting weekly leaderboard...");
        leaderboardService.resetWeeklyLeaderboard();
        log.info("Weekly leaderboard reset completed");
    }
    
    @Scheduled(fixedRate = 3600000)
    public void logSystemStatus() {
        log.info("System status check - Active users: {}", profileRepository.count());
    }
}
