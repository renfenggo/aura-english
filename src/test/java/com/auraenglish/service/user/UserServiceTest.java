package com.auraenglish.service.user;

import com.auraenglish.dto.LoginRequest;
import com.auraenglish.dto.RegisterRequest;
import com.auraenglish.entity.User;
import com.auraenglish.entity.UserProfile;
import com.auraenglish.repository.UserProfileRepository;
import com.auraenglish.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class UserServiceTest {
    
    @Mock
    private UserRepository userRepository;
    
    @Mock
    private UserProfileRepository userProfileRepository;
    
    @Mock
    private PasswordEncoder passwordEncoder;
    
    @InjectMocks
    private UserService userService;
    
    private RegisterRequest registerRequest;
    private User testUser;
    private UserProfile testProfile;
    
    @BeforeEach
    void setUp() {
        registerRequest = new RegisterRequest();
        registerRequest.setUsername("testuser");
        registerRequest.setPassword("Test123!");
        registerRequest.setEmail("test@example.com");
        registerRequest.setSchoolStage("JUNIOR");
        registerRequest.setGrade(7);
        
        testUser = User.builder()
                .userId(1L)
                .username("testuser")
                .passwordHash("encodedPassword")
                .email("test@example.com")
                .schoolStage("JUNIOR")
                .grade(7)
                .status("ACTIVE")
                .build();
        
        testProfile = UserProfile.builder()
                .profileId(1L)
                .user(testUser)
                .level(1)
                .experience(0L)
                .stamina(100)
                .maxStamina(100)
                .coin(0)
                .diamond(0)
                .build();
    }
    
    @Test
    void register_Success() {
        when(userRepository.existsByUsername("testuser")).thenReturn(false);
        when(userRepository.existsByEmail("test@example.com")).thenReturn(false);
        when(passwordEncoder.encode("Test123!")).thenReturn("encodedPassword");
        when(userRepository.save(any(User.class))).thenReturn(testUser);
        when(userProfileRepository.save(any(UserProfile.class))).thenReturn(testProfile);
        
        User result = userService.register(registerRequest);
        
        assertNotNull(result);
        assertEquals("testuser", result.getUsername());
        assertEquals("test@example.com", result.getEmail());
        verify(userRepository, times(1)).save(any(User.class));
        verify(userProfileRepository, times(1)).save(any(UserProfile.class));
    }
    
    @Test
    void register_UsernameExists_ThrowsException() {
        when(userRepository.existsByUsername("testuser")).thenReturn(true);
        
        assertThrows(RuntimeException.class, () -> userService.register(registerRequest));
        verify(userRepository, never()).save(any(User.class));
    }
    
    @Test
    void register_EmailExists_ThrowsException() {
        when(userRepository.existsByUsername("testuser")).thenReturn(false);
        when(userRepository.existsByEmail("test@example.com")).thenReturn(true);
        
        assertThrows(RuntimeException.class, () -> userService.register(registerRequest));
        verify(userRepository, never()).save(any(User.class));
    }
    
    @Test
    void login_Success() {
        LoginRequest loginRequest = new LoginRequest();
        loginRequest.setUsername("testuser");
        loginRequest.setPassword("Test123!");
        
        when(userRepository.findByUsernameOrEmail("testuser")).thenReturn(Optional.of(testUser));
        when(passwordEncoder.matches("Test123!", "encodedPassword")).thenReturn(true);
        when(userRepository.save(any(User.class))).thenReturn(testUser);
        
        User result = userService.login(loginRequest);
        
        assertNotNull(result);
        assertEquals("testuser", result.getUsername());
        verify(userRepository, times(1)).save(any(User.class));
    }
    
    @Test
    void login_UserNotFound_ThrowsException() {
        LoginRequest loginRequest = new LoginRequest();
        loginRequest.setUsername("nonexistent");
        loginRequest.setPassword("Test123!");
        
        when(userRepository.findByUsernameOrEmail("nonexistent")).thenReturn(Optional.empty());
        
        assertThrows(RuntimeException.class, () -> userService.login(loginRequest));
    }
    
    @Test
    void login_WrongPassword_ThrowsException() {
        LoginRequest loginRequest = new LoginRequest();
        loginRequest.setUsername("testuser");
        loginRequest.setPassword("WrongPassword");
        
        when(userRepository.findByUsernameOrEmail("testuser")).thenReturn(Optional.of(testUser));
        when(passwordEncoder.matches("WrongPassword", "encodedPassword")).thenReturn(false);
        
        assertThrows(RuntimeException.class, () -> userService.login(loginRequest));
    }
    
    @Test
    void findByUserId_Success() {
        when(userRepository.findById(1L)).thenReturn(Optional.of(testUser));
        
        Optional<User> result = userService.findByUserId(1L);
        
        assertTrue(result.isPresent());
        assertEquals("testuser", result.get().getUsername());
    }
    
    @Test
    void findProfileByUserId_Success() {
        when(userProfileRepository.findByUserUserId(1L)).thenReturn(Optional.of(testProfile));
        
        Optional<UserProfile> result = userService.findProfileByUserId(1L);
        
        assertTrue(result.isPresent());
        assertEquals(1, result.get().getLevel());
    }
    
    @Test
    void updateStamina_Success() {
        when(userProfileRepository.findByUserUserId(1L)).thenReturn(Optional.of(testProfile));
        when(userProfileRepository.save(any(UserProfile.class))).thenReturn(testProfile);
        
        UserProfile result = userService.updateStamina(1L, -10);
        
        assertNotNull(result);
        verify(userProfileRepository, times(1)).save(any(UserProfile.class));
    }
    
    @Test
    void updateStamina_InsufficientStamina_ThrowsException() {
        testProfile.setStamina(5);
        when(userProfileRepository.findByUserUserId(1L)).thenReturn(Optional.of(testProfile));
        
        assertThrows(RuntimeException.class, () -> userService.updateStamina(1L, -10));
    }
    
    @Test
    void addExperience_Success() {
        when(userProfileRepository.findByUserUserId(1L)).thenReturn(Optional.of(testProfile));
        when(userProfileRepository.save(any(UserProfile.class))).thenReturn(testProfile);
        
        UserProfile result = userService.addExperience(1L, 100L);
        
        assertNotNull(result);
        verify(userProfileRepository, times(1)).save(any(UserProfile.class));
    }
    
    @Test
    void addCoin_Success() {
        when(userProfileRepository.findByUserUserId(1L)).thenReturn(Optional.of(testProfile));
        when(userProfileRepository.save(any(UserProfile.class))).thenReturn(testProfile);
        
        UserProfile result = userService.addCoin(1L, 50);
        
        assertNotNull(result);
        verify(userProfileRepository, times(1)).save(any(UserProfile.class));
    }
}
