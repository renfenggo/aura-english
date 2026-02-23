-- =============================================
-- 教材版本和课程系统数据库表结构
-- =============================================

-- 教材版本表
CREATE TABLE IF NOT EXISTS textbook_editions (
    id SERIAL PRIMARY KEY,
    edition_code VARCHAR(50) UNIQUE NOT NULL,
    edition_name VARCHAR(100) NOT NULL,
    publisher VARCHAR(100),
    description TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 课程单元表
CREATE TABLE IF NOT EXISTS course_units (
    id SERIAL PRIMARY KEY,
    edition_id INTEGER REFERENCES textbook_editions(id),
    unit_number INTEGER NOT NULL,
    unit_code VARCHAR(50) NOT NULL,
    unit_name VARCHAR(200) NOT NULL,
    unit_name_en VARCHAR(200),
    grade INTEGER NOT NULL,
    semester VARCHAR(20) NOT NULL,
    description TEXT,
    learning_objectives TEXT[],
    key_vocabulary TEXT[],
    key_sentences TEXT[],
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(edition_id, unit_code)
);

-- 课程表
CREATE TABLE IF NOT EXISTS lessons (
    id SERIAL PRIMARY KEY,
    unit_id INTEGER REFERENCES course_units(id),
    lesson_number INTEGER NOT NULL,
    lesson_code VARCHAR(50) NOT NULL,
    lesson_name VARCHAR(200) NOT NULL,
    lesson_name_en VARCHAR(200),
    lesson_type VARCHAR(50) NOT NULL,
    description TEXT,
    learning_objectives TEXT[],
    key_vocabulary TEXT[],
    key_sentences TEXT[],
    grammar_points TEXT[],
    duration_minutes INTEGER DEFAULT 40,
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(unit_id, lesson_code)
);

-- 游戏关卡表
CREATE TABLE IF NOT EXISTS game_levels (
    id SERIAL PRIMARY KEY,
    lesson_id INTEGER REFERENCES lessons(id),
    game_number INTEGER NOT NULL,
    game_code VARCHAR(50) NOT NULL,
    game_name VARCHAR(200) NOT NULL,
    game_type VARCHAR(50) NOT NULL,
    description TEXT,
    game_config JSONB,
    difficulty INTEGER DEFAULT 1,
    time_limit INTEGER,
    max_score INTEGER DEFAULT 100,
    pass_score INTEGER DEFAULT 60,
    stamina_cost INTEGER DEFAULT 5,
    experience_reward INTEGER DEFAULT 10,
    coin_reward INTEGER DEFAULT 5,
    prerequisites INTEGER[],
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(lesson_id, game_code)
);

-- 课程单词关联表
CREATE TABLE IF NOT EXISTS lesson_vocabulary (
    id SERIAL PRIMARY KEY,
    lesson_id INTEGER REFERENCES lessons(id),
    vocabulary_id INTEGER REFERENCES vocabulary(id),
    word_order INTEGER DEFAULT 0,
    is_key_word BOOLEAN DEFAULT false,
    mastery_level INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(lesson_id, vocabulary_id)
);

-- 创建索引
CREATE INDEX idx_course_units_edition ON course_units(edition_id);
CREATE INDEX idx_course_units_grade_semester ON course_units(grade, semester);
CREATE INDEX idx_lessons_unit ON lessons(unit_id);
CREATE INDEX idx_game_levels_lesson ON game_levels(lesson_id);
CREATE INDEX idx_game_levels_type ON game_levels(game_type);
CREATE INDEX idx_lesson_vocabulary_lesson ON lesson_vocabulary(lesson_id);
CREATE INDEX idx_lesson_vocabulary_vocab ON lesson_vocabulary(vocabulary_id);

-- 注释
COMMENT ON TABLE textbook_editions IS '教材版本表';
COMMENT ON TABLE course_units IS '课程单元表';
COMMENT ON TABLE lessons IS '课程表';
COMMENT ON TABLE game_levels IS '游戏关卡表';
COMMENT ON TABLE lesson_vocabulary IS '课程单词关联表';

COMMENT ON COLUMN textbook_editions.edition_code IS '教材版本代码，如PEP, SU';
COMMENT ON COLUMN course_units.unit_code IS '单元代码，如PEP-G1U1';
COMMENT ON COLUMN lessons.lesson_code IS '课程代码，如PEP-G1U1-L1';
COMMENT ON COLUMN lessons.lesson_type IS '课程类型：VOCABULARY, GRAMMAR, SPEAKING, READING, LISTENING, WRITING';
COMMENT ON COLUMN game_levels.game_type IS '游戏类型：WORD_MATCH, SPELLING, LISTENING, SPEAKING, READING, GRAMMAR, SENTENCE_BUILD, DIALOGUE';
COMMENT ON COLUMN game_levels.game_config IS '游戏配置JSON，包含题目、选项、正确答案等';
