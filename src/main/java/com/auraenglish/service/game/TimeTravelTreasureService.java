package com.auraenglish.service.game;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

@Service
public class TimeTravelTreasureService {
    
    private static final Logger log = LoggerFactory.getLogger(TimeTravelTreasureService.class);
    
    public enum TreasureLocation {
        LONDON_BRIDGE,
        DINOSAUR_ISLAND,
        ANCIENT_EGYPT,
        SPACE_STATION
    }
    
    public enum WordPart {
        BRIDGE,
        EGG,
        PYRAMID,
        ROCKET
    }
    
    public Map<String, Object> unlockPathByReading(Long userId, String spokenWord, WordPart requiredPart, TreasureLocation location) {
        Map<String, Object> result = new HashMap<>();
        boolean isCorrect = requiredPart.name().equalsIgnoreCase(spokenWord.trim());
        
        if (isCorrect) {
            result.put(""success"", true);
            result.put(""message"", ""Great job! Path unlocked!"");
            result.put(""unlockedAt"", LocalDateTime.now());
        } else {
            result.put(""success"", false);
            result.put(""message"", ""Not quite! Try again!"");
        }
        
        return result;
    }
    
    @Transactional
    public Map<String, Object> askNPCForClue(Long userId, String question, String userGrammarAccuracy, TreasureLocation location) {
        Map<String, Object> result = new HashMap<>();
        double accuracy = 0.0;
        
        try {
            accuracy = Double.parseDouble(userGrammarAccuracy);
        } catch (NumberFormatException e) {
            log.warn(""Invalid grammar accuracy format: {}"", userGrammarAccuracy);
        }
        
        if (accuracy >= 70.0) {
            result.put(""clueType"", ""CLEAR"");
            result.put(""message"", ""Your grammar is accurate, NPC gives you a clear clue!"");
        } else if (accuracy >= 50.0) {
            result.put(""clueType"", ""FUZZY"");
            result.put(""message"", ""Your grammar has some issues, NPC gives you a fuzzy clue!"");
        } else {
            result.put(""clueType"", ""NONE"");
            result.put(""message"", ""The NPC cannot understand you, practice basic grammar first!"");
        }
        
        return result;
    }
    
    public Map<String, Object> challengeBoss(Long userId, String[] commands, int requiredCommands, TreasureLocation location, int timeLimitSeconds) {
        Map<String, Object> result = new HashMap<>();
        int correctCount = 0;
        
        for (String command : commands) {
            if (command != null && !command.trim().isEmpty()) {
                correctCount++;
            }
        }
        
        boolean isDefeated = correctCount >= requiredCommands;
        
        result.put(""success"", isDefeated);
        result.put(""correctCount"", correctCount);
        result.put(""requiredCount"", requiredCommands);
        
        if (isDefeated) {
            result.put(""message"", ""Congratulations! You defeated the boss!"");
        } else {
            result.put(""message"", ""You need more correct commands to defeat the boss!"");
        }
        
        return result;
    }
    
    public Map<String, Object> getGameProgress(Long userId) {
        Map<String, Object> progress = new HashMap<>();
        progress.put(""userId"", userId);
        progress.put(""progressPercentage"", 0.0);
        return progress;
    }
    
    public Map<String, Object> startTreasureHunt(Long userId, TreasureLocation startingLocation) {
        Map<String, Object> result = new HashMap<>();
        result.put(""userId"", userId);
        result.put(""startingLocation"", startingLocation.name());
        result.put(""message"", ""Welcome! Start your time travel treasure hunt!"");
        result.put(""startedAt"", LocalDateTime.now());
        return result;
    }
}