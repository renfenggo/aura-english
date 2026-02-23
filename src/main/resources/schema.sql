-- AuraEnglish Database Initialization Script
-- Version: 1.0
-- Date: 2026-02-20

-- Create database (run as superuser)
-- CREATE DATABASE aura_english OWNER aura;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20) UNIQUE,
    nickname VARCHAR(50),
    avatar_url VARCHAR(255),
    gender VARCHAR(10),
    birthday DATE,
    school_stage VARCHAR(20) NOT NULL,
    grade INTEGER NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_stage_grade ON users(school_stage, grade);

-- User profiles table
CREATE TABLE IF NOT EXISTS user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT UNIQUE NOT NULL REFERENCES users(user_id),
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
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_profiles_user ON user_profiles(user_id);
CREATE INDEX IF NOT EXISTS idx_profiles_level ON user_profiles(level DESC);

-- Level configs table
CREATE TABLE IF NOT EXISTS level_configs (
    level_id BIGSERIAL PRIMARY KEY,
    level_number INTEGER UNIQUE NOT NULL,
    stage VARCHAR(20) NOT NULL,
    theme VARCHAR(50),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    level_type VARCHAR(30) NOT NULL,
    difficulty INTEGER DEFAULT 1,
    stamina_cost INTEGER DEFAULT 5,
    pass_score DECIMAL(5,2) DEFAULT 60.00,
    max_score DECIMAL(5,2) DEFAULT 100.00,
    experience_reward INTEGER DEFAULT 10,
    coin_reward INTEGER DEFAULT 5,
    game_config JSONB,
    prerequisites INTEGER[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_levels_number ON level_configs(level_number);
CREATE INDEX IF NOT EXISTS idx_levels_stage ON level_configs(stage);
CREATE INDEX IF NOT EXISTS idx_levels_type ON level_configs(level_type);

-- Questions table
CREATE TABLE IF NOT EXISTS questions (
    question_id BIGSERIAL PRIMARY KEY,
    question_type VARCHAR(30) NOT NULL,
    stage VARCHAR(20) NOT NULL,
    difficulty INTEGER DEFAULT 1,
    content TEXT NOT NULL,
    options JSONB,
    answer TEXT NOT NULL,
    analysis TEXT,
    knowledge_points TEXT[],
    audio_url VARCHAR(255),
    image_url VARCHAR(255),
    use_count INTEGER DEFAULT 0,
    correct_count INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_questions_type ON questions(question_type);
CREATE INDEX IF NOT EXISTS idx_questions_stage ON questions(stage);
CREATE INDEX IF NOT EXISTS idx_questions_difficulty ON questions(difficulty);
CREATE INDEX IF NOT EXISTS idx_questions_knowledge ON questions USING GIN(knowledge_points);

-- Level questions table
CREATE TABLE IF NOT EXISTS level_questions (
    id BIGSERIAL PRIMARY KEY,
    level_id BIGINT NOT NULL REFERENCES level_configs(level_id),
    question_id BIGINT NOT NULL REFERENCES questions(question_id),
    sequence INTEGER NOT NULL,
    score DECIMAL(5,2) DEFAULT 10.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_level_questions_level ON level_questions(level_id);
CREATE UNIQUE INDEX IF NOT EXISTS idx_level_questions_unique ON level_questions(level_id, question_id);

-- User level records table
CREATE TABLE IF NOT EXISTS user_level_records (
    record_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    level_id BIGINT NOT NULL REFERENCES level_configs(level_id),
    score DECIMAL(5,2) NOT NULL,
    time_spent INTEGER,
    attempt_count INTEGER DEFAULT 1,
    is_passed BOOLEAN DEFAULT FALSE,
    is_perfect BOOLEAN DEFAULT FALSE,
    answers JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_records_user ON user_level_records(user_id);
CREATE INDEX IF NOT EXISTS idx_records_level ON user_level_records(level_id);
CREATE INDEX IF NOT EXISTS idx_records_user_level ON user_level_records(user_id, level_id);
CREATE INDEX IF NOT EXISTS idx_records_created ON user_level_records(created_at DESC);

-- User answers table
CREATE TABLE IF NOT EXISTS user_answers (
    answer_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    question_id BIGINT NOT NULL REFERENCES questions(question_id),
    user_answer TEXT NOT NULL,
    is_correct BOOLEAN NOT NULL,
    time_spent INTEGER,
    source VARCHAR(30),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_answers_user ON user_answers(user_id);
CREATE INDEX IF NOT EXISTS idx_answers_question ON user_answers(question_id);
CREATE INDEX IF NOT EXISTS idx_answers_user_correct ON user_answers(user_id, is_correct);
CREATE INDEX IF NOT EXISTS idx_answers_created ON user_answers(created_at DESC);

-- Dialog scenes table
CREATE TABLE IF NOT EXISTS dialog_scenes (
    scene_id BIGSERIAL PRIMARY KEY,
    scene_name VARCHAR(100) NOT NULL,
    scene_description TEXT,
    ai_role TEXT NOT NULL,
    ai_personality TEXT,
    stage VARCHAR(20) NOT NULL,
    difficulty INTEGER DEFAULT 1,
    target_phrases TEXT[],
    min_turns INTEGER DEFAULT 3,
    max_turns INTEGER DEFAULT 10,
    dialog_flow JSONB,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_scenes_stage ON dialog_scenes(stage);
CREATE INDEX IF NOT EXISTS idx_scenes_difficulty ON dialog_scenes(difficulty);

-- AI dialogs table
CREATE TABLE IF NOT EXISTS ai_dialogs (
    dialog_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    scene_id BIGINT REFERENCES dialog_scenes(scene_id),
    session_id VARCHAR(50) NOT NULL,
    role VARCHAR(20) NOT NULL,
    content TEXT NOT NULL,
    correction TEXT,
    feedback JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_dialogs_user ON ai_dialogs(user_id);
CREATE INDEX IF NOT EXISTS idx_dialogs_session ON ai_dialogs(session_id);
CREATE INDEX IF NOT EXISTS idx_dialogs_scene ON ai_dialogs(scene_id);

-- Speech evaluations table
CREATE TABLE IF NOT EXISTS speech_evaluations (
    eval_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    question_id BIGINT REFERENCES questions(question_id),
    audio_url VARCHAR(255) NOT NULL,
    target_text TEXT NOT NULL,
    accuracy_score DECIMAL(5,2),
    fluency_score DECIMAL(5,2),
    completeness_score DECIMAL(5,2),
    intonation_score DECIMAL(5,2),
    overall_score DECIMAL(5,2),
    feedback TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_speech_user ON speech_evaluations(user_id);
CREATE INDEX IF NOT EXISTS idx_speech_created ON speech_evaluations(created_at DESC);

-- Essay evaluations table
CREATE TABLE IF NOT EXISTS essay_evaluations (
    eval_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    topic VARCHAR(255) NOT NULL,
    requirements TEXT,
    essay_content TEXT NOT NULL,
    word_count INTEGER,
    overall_score DECIMAL(5,2),
    dimension_scores JSONB,
    corrections JSONB,
    suggestions JSONB,
    highlighted_essay TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_essay_user ON essay_evaluations(user_id);
CREATE INDEX IF NOT EXISTS idx_essay_created ON essay_evaluations(created_at DESC);

-- Achievements table
CREATE TABLE IF NOT EXISTS achievements (
    achievement_id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category VARCHAR(30) NOT NULL,
    condition_type VARCHAR(30) NOT NULL,
    condition_value INTEGER NOT NULL,
    coin_reward INTEGER DEFAULT 0,
    diamond_reward INTEGER DEFAULT 0,
    item_reward JSONB,
    icon_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_achievements_category ON achievements(category);

-- User achievements table
CREATE TABLE IF NOT EXISTS user_achievements (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    achievement_id BIGINT NOT NULL REFERENCES achievements(achievement_id),
    achieved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, achievement_id)
);

CREATE INDEX IF NOT EXISTS idx_user_achievements_user ON user_achievements(user_id);

-- Friendships table
CREATE TABLE IF NOT EXISTS friendships (
    friendship_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    friend_id BIGINT NOT NULL REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, friend_id),
    CHECK (user_id != friend_id)
);

CREATE INDEX IF NOT EXISTS idx_friendships_user ON friendships(user_id);
CREATE INDEX IF NOT EXISTS idx_friendships_friend ON friendships(friend_id);
CREATE INDEX IF NOT EXISTS idx_friendships_status ON friendships(status);

-- Insert default achievements
INSERT INTO achievements (code, name, description, category, condition_type, condition_value, coin_reward, diamond_reward) VALUES
('first_level', '初学者', '完成第1关', 'LEARNING', 'LEVEL_COUNT', 1, 10, 0),
('level_master_10', '小有所成', '完成10关', 'LEARNING', 'LEVEL_COUNT', 10, 30, 0),
('level_master_50', '学霸', '完成50关', 'LEARNING', 'LEVEL_COUNT', 50, 100, 0),
('level_master_100', '学神', '完成100关', 'LEARNING', 'LEVEL_COUNT', 100, 500, 10),
('perfect_score', '完美通关', '单关满分通关', 'SPECIAL', 'PERFECT_SCORE', 1, 20, 0),
('consecutive_7', '坚持不懈', '连续学习7天', 'PERSISTENCE', 'CONSECUTIVE_DAYS', 7, 50, 0),
('consecutive_30', '毅力之星', '连续学习30天', 'PERSISTENCE', 'CONSECUTIVE_DAYS', 30, 200, 5),
('consecutive_365', '永不放弃', '连续学习365天', 'PERSISTENCE', 'CONSECUTIVE_DAYS', 365, 1000, 50),
('social_10', '社交达人', '添加10个好友', 'SOCIAL', 'FRIEND_COUNT', 10, 50, 0),
('speed_star', '速度之星', '5分钟内完成关卡', 'SPECIAL', 'FAST_COMPLETE', 1, 30, 0)
ON CONFLICT (code) DO NOTHING;

-- Insert sample level configs for primary school
INSERT INTO level_configs (level_number, stage, theme, title, description, level_type, difficulty, stamina_cost, pass_score, experience_reward, coin_reward) VALUES
(1, 'PRIMARY', '魔法宠物岛', '宠物见面会', '学习基础问候语，与魔法宠物打招呼', 'VOCABULARY', 1, 5, 60.00, 10, 5),
(2, 'PRIMARY', '魔法宠物岛', '宠物名字', '学习询问和介绍名字', 'GRAMMAR', 1, 5, 60.00, 10, 5),
(3, 'PRIMARY', '魔法宠物岛', '宠物颜色', '学习颜色词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5),
(4, 'PRIMARY', '魔法宠物岛', '宠物数字', '学习数字1-10', 'VOCABULARY', 1, 5, 60.00, 10, 5),
(5, 'PRIMARY', '魔法宠物岛', '宠物餐厅', '学习点餐用语', 'SPEAKING', 2, 8, 60.00, 20, 10)
ON CONFLICT (level_number) DO NOTHING;

-- Insert sample dialog scenes
INSERT INTO dialog_scenes (scene_name, scene_description, ai_role, ai_personality, stage, difficulty, target_phrases, min_turns, max_turns) VALUES
('宠物见面会', '你刚来到魔法宠物岛，遇到了第一只魔法宠物', '魔法宠物小猫', '友好、活泼、喜欢说话', 'PRIMARY', 1, ARRAY['Hello', 'My name is...', 'Nice to meet you'], 3, 10),
('宠物餐厅', '你带着宠物来到餐厅，需要点餐', '餐厅服务员', '热情、专业、有耐心', 'PRIMARY', 2, ARRAY['I would like...', 'How much is...', 'Thank you'], 5, 15),
('宠物医院', '你的宠物生病了，需要带它去看医生', '宠物医生', '专业、温和、关心', 'PRIMARY', 2, ARRAY['My pet is...', 'What should I do', 'Thank you, doctor'], 5, 15)
ON CONFLICT DO NOTHING;

-- Insert sample questions for level 1
INSERT INTO questions (question_type, stage, difficulty, content, options, answer, analysis, knowledge_points) VALUES
('SINGLE_CHOICE', 'PRIMARY', 1, '选择正确的问候语', '{"A": "Goodbye", "B": "Hello", "C": "Sorry", "D": "Thanks"}', 'B', 'Hello是最常用的问候语', ARRAY['greeting', 'hello']),
('FILL_BLANK', 'PRIMARY', 1, '补全句子：My name ___ Tom.', 'null', 'is', 'My name is... 是自我介绍的标准句型', ARRAY['grammar', 'introduction']),
('SPEAKING', 'PRIMARY', 1, '请朗读：Hello, my name is Tom.', 'null', 'Hello, my name is Tom.', '注意发音清晰，语调自然', ARRAY['speaking', 'pronunciation'])
ON CONFLICT DO NOTHING;

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_user_profiles_updated_at BEFORE UPDATE ON user_profiles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_level_configs_updated_at BEFORE UPDATE ON level_configs
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_questions_updated_at BEFORE UPDATE ON questions
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_dialog_scenes_updated_at BEFORE UPDATE ON dialog_scenes
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_friendships_updated_at BEFORE UPDATE ON friendships
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Grant permissions
-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO aura;
-- GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO aura;
