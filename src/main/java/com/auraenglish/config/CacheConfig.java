package com.auraenglish.config;

import org.springframework.cache.CacheManager;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.redis.cache.RedisCacheConfiguration;
import org.springframework.data.redis.cache.RedisCacheManager;
import org.springframework.data.redis.connection.RedisConnectionFactory;
import org.springframework.data.redis.serializer.GenericJackson2JsonRedisSerializer;
import org.springframework.data.redis.serializer.RedisSerializationContext;
import org.springframework.data.redis.serializer.StringRedisSerializer;

import java.time.Duration;
import java.util.HashMap;
import java.util.Map;

@Configuration
@EnableCaching
public class CacheConfig {
    
    @Bean
    public CacheManager cacheManager(RedisConnectionFactory connectionFactory) {
        RedisCacheConfiguration defaultConfig = RedisCacheConfiguration.defaultCacheConfig()
                .entryTtl(Duration.ofMinutes(30))
                .serializeKeysWith(RedisSerializationContext.SerializationPair.fromSerializer(new StringRedisSerializer()))
                .serializeValuesWith(RedisSerializationContext.SerializationPair.fromSerializer(new GenericJackson2JsonRedisSerializer()))
                .disableCachingNullValues();
        
        Map<String, RedisCacheConfiguration> cacheConfigurations = new HashMap<>();
        
        cacheConfigurations.put("userProfiles", defaultConfig.entryTtl(Duration.ofHours(2)));
        cacheConfigurations.put("levelConfigs", defaultConfig.entryTtl(Duration.ofHours(24)));
        cacheConfigurations.put("questions", defaultConfig.entryTtl(Duration.ofHours(12)));
        cacheConfigurations.put("dialogueScenes", defaultConfig.entryTtl(Duration.ofHours(6)));
        cacheConfigurations.put("achievements", defaultConfig.entryTtl(Duration.ofHours(24)));
        cacheConfigurations.put("leaderboards", defaultConfig.entryTtl(Duration.ofMinutes(5)));
        cacheConfigurations.put("aiResponses", defaultConfig.entryTtl(Duration.ofHours(24)));
        cacheConfigurations.put("essayCorrections", defaultConfig.entryTtl(Duration.ofHours(72)));
        
        return RedisCacheManager.builder(connectionFactory)
                .cacheDefaults(defaultConfig)
                .withInitialCacheConfigurations(cacheConfigurations)
                .transactionAware()
                .build();
    }
}
