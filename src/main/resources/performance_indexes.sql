-- Performance Optimization Indexes
-- Version: 1.1
-- Date: 2026-02-21
-- Description: Additional indexes for performance optimization

-- Composite indexes for common query patterns

-- User profiles: optimize leaderboard queries
CREATE INDEX IF NOT EXISTS idx_profiles_level_exp ON user_profiles(level DESC, experience DESC);
CREATE INDEX IF NOT EXISTS idx_profiles_coin ON user_profiles(coin DESC);

-- User level records: optimize user progress queries
CREATE INDEX IF NOT EXISTS idx_records_user_status ON user_level_records(user_id, status);
CREATE INDEX IF NOT EXISTS idx_records_user_passed ON user_level_records(user_id) WHERE status IN ('PASSED', 'PERFECT');
CREATE INDEX IF NOT EXISTS idx_records_level_passed ON user_level_records(level_id, status);

-- Questions: optimize random question selection
CREATE INDEX IF NOT EXISTS idx_questions_stage_type ON questions(stage, question_type);
CREATE INDEX IF NOT EXISTS idx_questions_stage_difficulty ON questions(stage, difficulty);
CREATE INDEX IF NOT EXISTS idx_questions_active ON questions(status) WHERE status = 'ACTIVE';

-- Level configs: optimize level listing
CREATE INDEX IF NOT EXISTS idx_levels_stage_number ON level_configs(stage, level_number);
CREATE INDEX IF NOT EXISTS idx_levels_stage_difficulty ON level_configs(stage, difficulty);

-- Dialog scenes: optimize scene selection
CREATE INDEX IF NOT EXISTS idx_scenes_stage_status ON dialog_scenes(stage, status);
CREATE INDEX IF NOT EXISTS idx_scenes_active ON dialog_scenes(status) WHERE status = 'ACTIVE';

-- AI dialogs: optimize conversation history retrieval
CREATE INDEX IF NOT EXISTS idx_dialogs_user_created ON ai_dialogs(user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_dialogs_session_created ON ai_dialogs(session_id, created_at DESC);

-- User answers: optimize wrong answer analysis
CREATE INDEX IF NOT EXISTS idx_answers_user_wrong ON user_answers(user_id, is_correct) WHERE is_correct = false;
CREATE INDEX IF NOT EXISTS idx_answers_question_wrong ON user_answers(question_id, is_correct) WHERE is_correct = false;

-- Achievements: optimize achievement checking
CREATE INDEX IF NOT EXISTS idx_achievements_type_value ON achievements(condition_type, condition_value);
CREATE INDEX IF NOT EXISTS idx_user_achievements_user_date ON user_achievements(user_id, achieved_at DESC);

-- Friendships: optimize friend list queries
CREATE INDEX IF NOT EXISTS idx_friendships_user_status ON friendships(user_id, status);
CREATE INDEX IF NOT EXISTS idx_friendships_accepted ON friendships(status) WHERE status = 'ACCEPTED';

-- Speech evaluations: optimize user history
CREATE INDEX IF NOT EXISTS idx_speech_user_score ON speech_evaluations(user_id, overall_score DESC);

-- Essay evaluations: optimize user history
CREATE INDEX IF NOT EXISTS idx_essay_user_score ON essay_evaluations(user_id, overall_score DESC);

-- Partial indexes for active records
CREATE INDEX IF NOT EXISTS idx_users_active ON users(status) WHERE status = 'ACTIVE';
CREATE INDEX IF NOT EXISTS idx_questions_active_stage ON questions(stage, status) WHERE status = 'ACTIVE';

-- Analyze tables to update statistics
ANALYZE users;
ANALYZE user_profiles;
ANALYZE level_configs;
ANALYZE questions;
ANALYZE user_level_records;
ANALYZE user_answers;
ANALYZE dialog_scenes;
ANALYZE ai_dialogs;
ANALYZE speech_evaluations;
ANALYZE essay_evaluations;
ANALYZE achievements;
ANALYZE user_achievements;
ANALYZE friendships;
