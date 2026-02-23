package com.auraenglish.config;

import org.springframework.amqp.core.*;
import org.springframework.amqp.rabbit.config.SimpleRabbitListenerContainerFactory;
import org.springframework.amqp.rabbit.connection.ConnectionFactory;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.amqp.support.converter.Jackson2JsonMessageConverter;
import org.springframework.amqp.support.converter.MessageConverter;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RabbitMQConfig {
    
    public static final String SPEECH_EVALUATION_QUEUE = "speech.evaluation.queue";
    public static final String ESSAY_CORRECTION_QUEUE = "essay.correction.queue";
    public static final String NOTIFICATION_QUEUE = "notification.queue";
    
    public static final String AI_EXCHANGE = "ai.exchange";
    public static final String NOTIFICATION_EXCHANGE = "notification.exchange";
    
    public static final String SPEECH_EVALUATION_ROUTING_KEY = "speech.evaluation";
    public static final String ESSAY_CORRECTION_ROUTING_KEY = "essay.correction";
    public static final String NOTIFICATION_ROUTING_KEY = "notification";
    
    @Bean
    public Queue speechEvaluationQueue() {
        return QueueBuilder.durable(SPEECH_EVALUATION_QUEUE)
                .withArgument("x-message-ttl", 60000)
                .build();
    }
    
    @Bean
    public Queue essayCorrectionQueue() {
        return QueueBuilder.durable(ESSAY_CORRECTION_QUEUE)
                .withArgument("x-message-ttl", 120000)
                .build();
    }
    
    @Bean
    public Queue notificationQueue() {
        return QueueBuilder.durable(NOTIFICATION_QUEUE)
                .withArgument("x-message-ttl", 30000)
                .build();
    }
    
    @Bean
    public DirectExchange aiExchange() {
        return new DirectExchange(AI_EXCHANGE);
    }
    
    @Bean
    public DirectExchange notificationExchange() {
        return new DirectExchange(NOTIFICATION_EXCHANGE);
    }
    
    @Bean
    public Binding speechEvaluationBinding() {
        return BindingBuilder.bind(speechEvaluationQueue())
                .to(aiExchange())
                .with(SPEECH_EVALUATION_ROUTING_KEY);
    }
    
    @Bean
    public Binding essayCorrectionBinding() {
        return BindingBuilder.bind(essayCorrectionQueue())
                .to(aiExchange())
                .with(ESSAY_CORRECTION_ROUTING_KEY);
    }
    
    @Bean
    public Binding notificationBinding() {
        return BindingBuilder.bind(notificationQueue())
                .to(notificationExchange())
                .with(NOTIFICATION_ROUTING_KEY);
    }
    
    @Bean
    public MessageConverter jsonMessageConverter() {
        return new Jackson2JsonMessageConverter();
    }
    
    @Bean
    public RabbitTemplate rabbitTemplate(ConnectionFactory connectionFactory) {
        RabbitTemplate template = new RabbitTemplate(connectionFactory);
        template.setMessageConverter(jsonMessageConverter());
        return template;
    }
    
    @Bean
    public SimpleRabbitListenerContainerFactory rabbitListenerContainerFactory(
            ConnectionFactory connectionFactory) {
        SimpleRabbitListenerContainerFactory factory = new SimpleRabbitListenerContainerFactory();
        factory.setConnectionFactory(connectionFactory);
        factory.setMessageConverter(jsonMessageConverter());
        factory.setConcurrentConsumers(3);
        factory.setMaxConcurrentConsumers(10);
        factory.setPrefetchCount(1);
        return factory;
    }
}
