package com.auraenglish.service.ai;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class WeightedAssessmentService {
    
    private static final Logger log = LoggerFactory.getLogger(WeightedAssessmentService.class);
    
    public enum LearningStage {
        PRIMARY(""小学""),
        MIDDLE(""初中""),
        HIGH(""高中"");
        
        public String getDisplayName() {
            return this.name();
        }
    }
    
    public Map<String, Object> calculateScore(
            Double pronunciationScore,
            Double grammarScore,
            Double logicScore,
            LearningStage stage) {
        
        if (pronunciationScore == null || grammarScore == null || logicScore == null) {
            throw new IllegalArgumentException(""评分数据不能为空"");
        }
        
        Map<String, Double> weights = getWeights(stage);
        double alpha = weights.get(""pronunciation"");
        double beta = weights.get(""grammar"");
        double gamma = weights.get(""logic"");
        
        double totalScore = alpha * pronunciationScore + 
                          beta * grammarScore + 
                          gamma * logicScore;
        
        boolean isPassed = determinePassStatus(totalScore, stage);
        
        Map<String, Object> result = new HashMap<>();
        result.put(""totalScore"", totalScore);
        result.put(""pronunciationScore"", pronunciationScore);
        result.put(""grammarScore"", grammarScore);
        result.put(""logicScore"", logicScore);
        result.put(""weights"", weights);
        result.put(""stage"", stage);
        result.put(""isPassed"", isPassed);
        result.put(""feedback"", generateFeedback(stage, totalScore, isPassed));
        
        log.debug(""Calculated score for {}: total={}, passed={}"", stage, totalScore, isPassed);
        
        return result;
    }
    
    private Map<String, Double> getWeights(LearningStage stage) {
        return switch (stage) {
            case PRIMARY -> Map.of(
                ""pronunciation"", 0.7,
                ""grammar"", 0.2,
                ""logic"", 0.1
            );
            case MIDDLE -> Map.of(
                ""pronunciation"", 0.5,
                ""grammar"", 0.3,
                ""logic"", 0.2
            );
            case HIGH -> Map.of(
                ""pronunciation"", 0.3,
                ""grammar"", 0.35,
                ""logic"", 0.35
            );
        };
    }
    
    private boolean determinePassStatus(double totalScore, LearningStage stage) {
        return switch (stage) {
            case PRIMARY -> totalScore >= 50.0;
            case MIDDLE -> totalScore >= 60.0;
            case HIGH -> totalScore >= 70.0;
        };
    }
    
    private String generateFeedback(LearningStage stage, double totalScore, boolean isPassed) {
        if (isPassed) {
            return switch (stage) {
                case PRIMARY -> ""太棒了！你敢开口说英语，这很重要！继续加油！"" ;
                case MIDDLE -> ""做得不错！语法和发音都有进步，继续保持！"" ;
                case HIGH -> ""优秀！你的逻辑表达和语法都很准确！"" ;
            };
        } else {
            return switch (stage) {
                case PRIMARY -> ""没关系，多练习几次就能进步！敢于开口就是成功！"" ;
                case MIDDLE -> ""还需要多练习，注意语法和发音的准确性！"" ;
                case HIGH -> ""需要加强语法和逻辑表达，建议多读例句！"" ;
            };
        }
    }
    
    public Map<String, Object> evaluateSpeech(
            String transcription,
            String referenceText,
            LearningStage stage) {
        
        double pronunciationScore = calculatePronunciationScore(transcription, referenceText);
        double grammarScore = calculateGrammarScore(transcription);
        double logicScore = calculateLogicScore(transcription, referenceText);
        
        return calculateScore(pronunciationScore, grammarScore, logicScore, stage);
    }
    
    private double calculatePronunciationScore(String transcription, String referenceText) {
        if (transcription == null || referenceText == null) {
            return 0.0;
        }
        
        String[] transWords = transcription.toLowerCase().split(""\\s+"");
        String[] refWords = referenceText.toLowerCase().split(""\\s+"");
        
        int matchCount = 0;
        for (String word : transWords) {
            for (String refWord : refWords) {
                if (word.equals(refWord)) {
                    matchCount++;
                    break;
                }
            }
        }
        
        double accuracy = transWords.length > 0 ? 
            (double) matchCount / transWords.length : 0.0;
        
        return accuracy * 100.0;
    }
    
    private double calculateGrammarScore(String transcription) {
        if (transcription == null || transcription.trim().isEmpty()) {
            return 0.0;
        }
        
        double score = 100.0;
        
        if (!transcription.matches("".*[.!?]$"")) {
            score -= 10.0;
        }
        
        if (transcription.matches("".*\\b[aA]\\b.*"") {
            score -= 5.0;
        }
        
        if (transcription.matches("".*\\bthe\\b.*\\bthe\\b.*"") {
            score -= 5.0;
        }
        
        return Math.max(score, 0.0);
    }
    
    private double calculateLogicScore(String transcription, String referenceText) {
        if (transcription == null || referenceText == null) {
            return 0.0;
        }
        
        double score = 100.0;
        
        String[] transWords = transcription.toLowerCase().split(""\\s+"");
        String[] refWords = referenceText.toLowerCase().split(""\\s+"");
        
        if (transWords.length < refWords.length * 0.5) {
            score -= 20.0;
        }
        
        if (transWords.length > refWords.length * 1.5) {
            score -= 10.0;
        }
        
        return Math.max(score, 0.0);
    }
}