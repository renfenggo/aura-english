-- Level Sessions Table - 关卡实例表
-- 用于记录用户闯关轨迹，生成错题本

CREATE TABLE IF NOT EXISTS level_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    level_id BIGINT NOT NULL,
    stage VARCHAR(50),
    session_status VARCHAR(20) DEFAULT 'IN_PROGRESS',
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    duration_seconds INTEGER,
    total_questions INTEGER DEFAULT 0,
    correct_answers INTEGER DEFAULT 0,
    wrong_answers INTEGER DEFAULT 0,
    score DOUBLE PRECISION DEFAULT 0.0,
    stars INTEGER DEFAULT 0,
    is_passed BOOLEAN DEFAULT FALSE,
    attempts INTEGER DEFAULT 1,
    answer_records JSONB,
    wrong_questions JSONB,
    performance_metrics JSONB,
    pronunciation_score DOUBLE PRECISION,
    grammar_score DOUBLE PRECISION,
    logic_score DOUBLE PRECISION,
    ai_feedback TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_level_session_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_level_session_level FOREIGN KEY (level_id) REFERENCES level_configs(level_id) ON DELETE CASCADE
);

-- 创建索引以优化查询性能
CREATE INDEX IF NOT EXISTS idx_level_sessions_user ON level_sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_level_sessions_level ON level_sessions(level_id);
CREATE INDEX IF NOT EXISTS idx_level_sessions_user_level ON level_sessions(user_id, level_id);
CREATE INDEX IF NOT EXISTS idx_level_sessions_status ON level_sessions(session_status);
CREATE INDEX IF NOT EXISTS idx_level_sessions_passed ON level_sessions(is_passed);
CREATE INDEX IF NOT EXISTS idx_level_sessions_created ON level_sessions(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_level_sessions_user_created ON level_sessions(user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_level_sessions_stage ON level_sessions(stage);

-- 添加注释
COMMENT ON TABLE level_sessions IS '关卡实例表 - 记录用户每次闯关的详细轨迹';
COMMENT ON COLUMN level_sessions.session_id IS '会话ID';
COMMENT ON COLUMN level_sessions.user_id IS '用户ID';
COMMENT ON COLUMN level_sessions.level_id IS '关卡ID';
COMMENT ON COLUMN level_sessions.stage IS '关卡阶段';
COMMENT ON COLUMN level_sessions.session_status IS '会话状态: IN_PROGRESS, COMPLETED, ABANDONED';
COMMENT ON COLUMN level_sessions.start_time IS '开始时间';
COMMENT ON COLUMN level_sessions.end_time IS '结束时间';
COMMENT ON COLUMN level_sessions.duration_seconds IS '持续时间（秒）';
COMMENT ON COLUMN level_sessions.total_questions IS '总题目数';
COMMENT ON COLUMN level_sessions.correct_answers IS '正确答案数';
COMMENT ON COLUMN level_sessions.wrong_answers IS '错误答案数';
COMMENT ON COLUMN level_sessions.score IS '得分';
COMMENT ON COLUMN level_sessions.stars IS '星级评价（1-3星）';
COMMENT ON COLUMN level_sessions.is_passed IS '是否通过';
COMMENT ON COLUMN level_sessions.attempts IS '尝试次数';
COMMENT ON COLUMN level_sessions.answer_records IS '答题记录（JSON格式）';
COMMENT ON COLUMN level_sessions.wrong_questions IS '错题记录（JSON格式）';
COMMENT ON COLUMN level_sessions.performance_metrics IS '性能指标（JSON格式）';
COMMENT ON COLUMN level_sessions.pronunciation_score IS '发音得分';
COMMENT ON COLUMN level_sessions.grammar_score IS '语法得分';
COMMENT ON COLUMN level_sessions.logic_score IS '逻辑得分';
COMMENT ON COLUMN level_sessions.ai_feedback IS 'AI反馈';
COMMENT ON COLUMN level_sessions.created_at IS '创建时间';
COMMENT ON COLUMN level_sessions.updated_at IS '更新时间';

-- 添加触发器自动更新 updated_at
CREATE OR REPLACE FUNCTION update_level_sessions_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_level_sessions_updated_at
    BEFORE UPDATE ON level_sessions
    FOR EACH ROW
    EXECUTE FUNCTION update_level_sessions_updated_at();
