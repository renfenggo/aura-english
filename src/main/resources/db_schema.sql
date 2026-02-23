-- Aura English Database Schema
-- PostgreSQL Initialization Script

-- Drop existing tables if they exist
DROP TABLE IF EXISTS level_sessions CASCADE;
DROP TABLE IF EXISTS user_level_records CASCADE;
DROP TABLE IF EXISTS dialogue_sessions CASCADE;
DROP TABLE IF EXISTS dialogue_scenes CASCADE;
DROP TABLE IF EXISTS questions CASCADE;
DROP TABLE IF EXISTS level_configs CASCADE;
DROP TABLE IF EXISTS user_profiles CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- Users Table
CREATE TABLE users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nickname VARCHAR(50),
    avatar_url VARCHAR(500),
    phone VARCHAR(20),
    birth_date DATE,
    stage VARCHAR(20) DEFAULT 'PRIMARY',
    grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- User Profiles Table (User Growth)
CREATE TABLE user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE,
    level INTEGER DEFAULT 1,
    experience BIGINT DEFAULT 0,
    stamina INTEGER DEFAULT 100,
    max_stamina INTEGER DEFAULT 100,
    coin INTEGER DEFAULT 0,
    diamond INTEGER DEFAULT 0,
    consecutive_days INTEGER DEFAULT 0,
    total_study_time INTEGER DEFAULT 0,
    total_questions INTEGER DEFAULT 0,
    correct_questions INTEGER DEFAULT 0,
    current_level_id INTEGER DEFAULT 1,
    preferences JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_profile_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Level Config Table (Level Node)
CREATE TABLE level_configs (
    level_id BIGSERIAL PRIMARY KEY,
    level_number INTEGER UNIQUE NOT NULL,
    stage VARCHAR(20) NOT NULL,
    grade INTEGER,
    theme VARCHAR(50),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    level_type VARCHAR(30) NOT NULL,
    difficulty INTEGER DEFAULT 1,
    stamina_cost INTEGER DEFAULT 5,
    pass_score NUMERIC(5,2) DEFAULT 60.00,
    max_score NUMERIC(5,2) DEFAULT 100.00,
    experience_reward INTEGER DEFAULT 10,
    coin_reward INTEGER DEFAULT 5,
    game_config JSONB,
    prerequisites INTEGER[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Questions Table
CREATE TABLE questions (
    question_id BIGSERIAL PRIMARY KEY,
    level_id BIGINT NOT NULL,
    question_type VARCHAR(30) NOT NULL,
    question_text TEXT NOT NULL,
    options JSONB,
    correct_answer TEXT NOT NULL,
    explanation TEXT,
    difficulty INTEGER DEFAULT 1,
    order_index INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_question_level FOREIGN KEY (level_id) REFERENCES level_configs(level_id) ON DELETE CASCADE
);

-- Level Sessions Table
CREATE TABLE level_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    level_id BIGINT NOT NULL,
    stage VARCHAR(20),
    session_status VARCHAR(20) DEFAULT 'IN_PROGRESS',
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    duration_seconds INTEGER,
    total_questions INTEGER DEFAULT 0,
    correct_answers INTEGER DEFAULT 0,
    wrong_answers INTEGER DEFAULT 0,
    score NUMERIC(5,2) DEFAULT 0.0,
    stars INTEGER DEFAULT 0,
    is_passed BOOLEAN DEFAULT FALSE,
    attempts INTEGER DEFAULT 1,
    answer_records JSONB,
    wrong_questions JSONB,
    performance_metrics JSONB,
    pronunciation_score NUMERIC(5,2),
    grammar_score NUMERIC(5,2),
    logic_score NUMERIC(5,2),
    ai_feedback TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_session_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_session_level FOREIGN KEY (level_id) REFERENCES level_configs(level_id) ON DELETE CASCADE
);

-- User Level Records Table
CREATE TABLE user_level_records (
    record_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    level_id BIGINT NOT NULL,
    best_score NUMERIC(5,2) DEFAULT 0.0,
    best_stars INTEGER DEFAULT 0,
    total_attempts INTEGER DEFAULT 0,
    best_duration_seconds INTEGER,
    last_played_at TIMESTAMP,
    is_unlocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_record_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_record_level FOREIGN KEY (level_id) REFERENCES level_configs(level_id) ON DELETE CASCADE,
    CONSTRAINT uk_user_level UNIQUE(user_id, level_id)
);

-- Dialogue Scenes Table
CREATE TABLE dialogue_scenes (
    scene_id BIGSERIAL PRIMARY KEY,
    scene_name VARCHAR(100) NOT NULL,
    stage VARCHAR(20) NOT NULL,
    theme VARCHAR(50),
    description TEXT,
    difficulty INTEGER DEFAULT 1,
    npc_name VARCHAR(50),
    npc_avatar_url VARCHAR(500),
    scene_config JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Dialogue Sessions Table
CREATE TABLE dialogue_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    scene_id BIGINT NOT NULL,
    session_status VARCHAR(20) DEFAULT 'IN_PROGRESS',
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP,
    total_messages INTEGER DEFAULT 0,
    ai_feedback TEXT,
    grammar_score NUMERIC(5,2),
    vocabulary_score NUMERIC(5,2),
    fluency_score NUMERIC(5,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_dialogue_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_dialogue_scene FOREIGN KEY (scene_id) REFERENCES dialogue_scenes(scene_id) ON DELETE CASCADE
);

-- Create Indexes for Performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_user_profiles_level ON user_profiles(level);
CREATE INDEX idx_level_configs_level_number ON level_configs(level_number);
CREATE INDEX idx_level_configs_stage ON level_configs(stage);
CREATE INDEX idx_level_sessions_user_id ON level_sessions(user_id);
CREATE INDEX idx_level_sessions_level_id ON level_sessions(level_id);
CREATE INDEX idx_level_sessions_status ON level_sessions(session_status);
CREATE INDEX idx_user_level_records_user_id ON user_level_records(user_id);
CREATE INDEX idx_user_level_records_level_id ON user_level_records(level_id);
CREATE INDEX idx_dialogue_sessions_user_id ON dialogue_sessions(user_id);
CREATE INDEX idx_questions_level_id ON questions(level_id);

-- Insert Sample Data
INSERT INTO users (username, email, password, nickname, stage, grade) VALUES
('test_user', 'test@example.com', '.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7i', 'Test User', 'PRIMARY', 3);

INSERT INTO user_profiles (user_id, level, experience, stamina, coin) VALUES
(1, 1, 0, 100, 0);

INSERT INTO level_configs (level_number, stage, title, description, level_type, difficulty, stamina_cost, pass_score, experience_reward, coin_reward) VALUES
(1, 'PRIMARY', 'Welcome to Aura', 'Start your English learning journey!', 'READING', 1, 5, 60.00, 10, 5),
(2, 'PRIMARY', 'Basic Words', 'Learn your first English words', 'READING', 1, 5, 60.00, 15, 5),
(3, 'PRIMARY', 'Simple Sentences', 'Form your first sentences', 'READING', 2, 10, 60.00, 20, 10);

-- Insert Sample Questions
INSERT INTO questions (level_id, question_type, question_text, options, correct_answer, explanation, difficulty, order_index) VALUES
(1, 'READING', 'What is the English word for "苹果"?', '["Apple", "Banana", "Orange", "Grape"]', 'Apple', 'Apple is the correct translation for 苹果', 1, 1),
(1, 'READING', 'Choose the correct color: "红色"', '["Red", "Blue", "Green", "Yellow"]', 'Red', 'Red is the color red', 1, 2);

-- Insert Sample Dialogue Scene
INSERT INTO dialogue_scenes (scene_name, stage, theme, description, npc_name, difficulty) VALUES
('London Bridge', 'PRIMARY', 'History', 'Welcome to London Bridge! Ask the guard about the missing word parts.', 'Guard Tom', 1);

COMMIT;