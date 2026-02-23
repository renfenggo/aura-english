-- =============================================
-- 人教版新起点一年级下册课程内容
-- =============================================

-- Unit 1: Classroom
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 1, 'PEP-G1U1-D2', '教室', 'Classroom', 1, '下册', 
'学习教室相关词汇和句型',
ARRAY['认识教室物品', '学会描述位置', '学会询问位置'],
ARRAY['door', 'window', 'desk', 'chair', 'blackboard', 'light', 'floor', 'wall'],
ARRAY['Where is ...?', 'It''s in/on/under ...', 'Put ... in/on/under ...']);

-- Unit 1 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U1-D2'), 1, 'PEP-G1U1-D2-L1', '教室物品', 'Classroom Objects', 'VOCABULARY',
'学习教室物品的英文名称',
ARRAY['认读教室物品单词', '听懂物品名称', '能指认物品'],
ARRAY['door', 'window', 'desk', 'chair'],
ARRAY['What''s this?', 'It''s a door.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U1-D2'), 2, 'PEP-G1U1-D2-L2', '更多教室物品', 'More Classroom Objects', 'VOCABULARY',
'学习更多教室物品',
ARRAY['认读更多教室物品', '区分不同物品', '能描述物品'],
ARRAY['blackboard', 'light', 'floor', 'wall'],
ARRAY['Open the door.', 'Close the window.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U1-D2'), 3, 'PEP-G1U1-D2-L3', '位置描述', 'Describing Positions', 'GRAMMAR',
'学习描述物品位置',
ARRAY['学会使用方位介词', '学会询问位置', '能描述位置'],
ARRAY['in', 'on', 'under', 'where'],
ARRAY['Where is the ...?', 'It''s in/on/under the ...'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L1'), 1, 'PEP-G1U1-D2-L1-G1', '物品配对', 'WORD_MATCH', '将教室物品单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L1'), 2, 'PEP-G1U1-D2-L1-G2', '听音选物品', 'LISTENING', '听单词发音，选择正确的物品', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L1'), 3, 'PEP-G1U1-D2-L1-G3', '物品拼写', 'SPELLING', '拼写教室物品单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L1'), 4, 'PEP-G1U1-D2-L1-G4', '物品分类', 'WORD_MATCH', '将物品按类别分类', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L2'), 1, 'PEP-G1U1-D2-L2-G1', '物品配对', 'WORD_MATCH', '将教室物品单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L2'), 2, 'PEP-G1U1-D2-L2-G2', '听音选物品', 'LISTENING', '听单词发音，选择正确的物品', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L2'), 3, 'PEP-G1U1-D2-L2-G3', '物品拼写', 'SPELLING', '拼写教室物品单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L2'), 4, 'PEP-G1U1-D2-L2-G4', '指令练习', 'LISTENING', '听指令执行动作', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L3'), 1, 'PEP-G1U1-D2-L3-G1', '位置练习', 'GRAMMAR', '选择正确的方位介词', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L3'), 2, 'PEP-G1U1-D2-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L3'), 3, 'PEP-G1U1-D2-L3-G3', '对话练习', 'DIALOGUE', '模拟对话询问和回答位置', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-D2-L3'), 4, 'PEP-G1U1-D2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- Unit 2: Room
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 2, 'PEP-G1U2-D2', '房间', 'Room', 1, '下册', 
'学习房间相关词汇和句型',
ARRAY['认识房间物品', '学会描述房间', '学会表达拥有'],
ARRAY['bed', 'table', 'sofa', 'lamp', 'TV', 'phone', 'clock', 'room'],
ARRAY['This is my room.', 'I have a ...', 'There is a ...']);

-- Unit 2 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U2-D2'), 1, 'PEP-G1U2-D2-L1', '房间物品', 'Room Objects', 'VOCABULARY',
'学习房间物品的英文名称',
ARRAY['认读房间物品单词', '听懂物品名称', '能指认物品'],
ARRAY['bed', 'table', 'sofa', 'lamp'],
ARRAY['What''s this?', 'It''s a bed.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U2-D2'), 2, 'PEP-G1U2-D2-L2', '更多房间物品', 'More Room Objects', 'VOCABULARY',
'学习更多房间物品',
ARRAY['认读更多房间物品', '区分不同物品', '能描述物品'],
ARRAY['TV', 'phone', 'clock', 'room'],
ARRAY['I have a TV in my room.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U2-D2'), 3, 'PEP-G1U2-D2-L3', '我的房间', 'My Room', 'SPEAKING',
'学习描述自己的房间',
ARRAY['学会描述房间', '学会表达拥有', '能介绍房间'],
ARRAY['my', 'your', 'his', 'her'],
ARRAY['This is my room.', 'I have a ...'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L1'), 1, 'PEP-G1U2-D2-L1-G1', '物品配对', 'WORD_MATCH', '将房间物品单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L1'), 2, 'PEP-G1U2-D2-L1-G2', '听音选物品', 'LISTENING', '听单词发音，选择正确的物品', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L1'), 3, 'PEP-G1U2-D2-L1-G3', '物品拼写', 'SPELLING', '拼写房间物品单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L1'), 4, 'PEP-G1U2-D2-L1-G4', '物品分类', 'WORD_MATCH', '将物品按房间分类', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L2'), 1, 'PEP-G1U2-D2-L2-G1', '物品配对', 'WORD_MATCH', '将房间物品单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L2'), 2, 'PEP-G1U2-D2-L2-G2', '听音选物品', 'LISTENING', '听单词发音，选择正确的物品', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L2'), 3, 'PEP-G1U2-D2-L2-G3', '物品拼写', 'SPELLING', '拼写房间物品单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L2'), 4, 'PEP-G1U2-D2-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L3'), 1, 'PEP-G1U2-D2-L3-G1', '口语练习', 'SPEAKING', '描述自己的房间', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L3'), 2, 'PEP-G1U2-D2-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L3'), 3, 'PEP-G1U2-D2-L3-G3', '对话练习', 'DIALOGUE', '模拟对话介绍房间', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-D2-L3'), 4, 'PEP-G1U2-D2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- Unit 3: Toys
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 3, 'PEP-G1U3-D2', '玩具', 'Toys', 1, '下册', 
'学习玩具相关词汇和句型',
ARRAY['认识常见玩具', '学会描述玩具', '学会表达喜好'],
ARRAY['ball', 'doll', 'car', 'plane', 'boat', 'train', 'kite', 'toy'],
ARRAY['What''s this?', 'It''s a ...', 'I like ...', 'Do you have ...?']);

-- Unit 3 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U3-D2'), 1, 'PEP-G1U3-D2-L1', '认识玩具', 'Toys', 'VOCABULARY',
'学习常见玩具的英文名称',
ARRAY['认读玩具单词', '听懂玩具名称', '能指认玩具'],
ARRAY['ball', 'doll', 'car', 'plane'],
ARRAY['What''s this?', 'It''s a ball.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U3-D2'), 2, 'PEP-G1U3-D2-L2', '更多玩具', 'More Toys', 'VOCABULARY',
'学习更多玩具的英文名称',
ARRAY['认读更多玩具单词', '区分不同玩具', '能描述玩具'],
ARRAY['boat', 'train', 'kite', 'toy'],
ARRAY['I have a toy car.', 'It''s cool.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U3-D2'), 3, 'PEP-G1U3-D2-L3', '我的玩具', 'My Toys', 'SPEAKING',
'学习描述自己的玩具',
ARRAY['学会描述玩具', '学会表达拥有', '能进行简单对话'],
ARRAY['have', 'play', 'with'],
ARRAY['I have a ...', 'Do you have ...?', 'Yes, I do. / No, I don''t.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L1'), 1, 'PEP-G1U3-D2-L1-G1', '玩具配对', 'WORD_MATCH', '将玩具单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L1'), 2, 'PEP-G1U3-D2-L1-G2', '听音选玩具', 'LISTENING', '听玩具单词，选择正确的玩具', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L1'), 3, 'PEP-G1U3-D2-L1-G3', '玩具拼写', 'SPELLING', '拼写玩具单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L1'), 4, 'PEP-G1U3-D2-L1-G4', '玩具消消乐', 'WORD_MATCH', '找到相同的玩具单词配对消除', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L2'), 1, 'PEP-G1U3-D2-L2-G1', '玩具配对', 'WORD_MATCH', '将玩具单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L2'), 2, 'PEP-G1U3-D2-L2-G2', '听音选玩具', 'LISTENING', '听玩具单词，选择正确的玩具', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L2'), 3, 'PEP-G1U3-D2-L2-G3', '玩具拼写', 'SPELLING', '拼写玩具单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L2'), 4, 'PEP-G1U3-D2-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L3'), 1, 'PEP-G1U3-D2-L3-G1', '表达拥有', 'SPEAKING', '练习表达拥有玩具', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L3'), 2, 'PEP-G1U3-D2-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答拥有', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L3'), 3, 'PEP-G1U3-D2-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-D2-L3'), 4, 'PEP-G1U3-D2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- Unit 4: Food
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 4, 'PEP-G1U4-D2', '食物', 'Food', 1, '下册', 
'学习食物相关词汇和句型',
ARRAY['认识常见食物', '学会描述食物', '学会表达喜好'],
ARRAY['rice', 'noodles', 'bread', 'egg', 'milk', 'juice', 'cake', 'ice cream'],
ARRAY['What''s this?', 'It''s ...', 'I like ...', 'Do you like ...?']);

-- Unit 4 Lesson 1-3 (简化版，结构同上)
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U4-D2'), 1, 'PEP-G1U4-D2-L1', '认识食物', 'Food', 'VOCABULARY',
'学习常见食物的英文名称',
ARRAY['认读食物单词', '听懂食物名称', '能指认食物'],
ARRAY['rice', 'noodles', 'bread', 'egg'],
ARRAY['What''s this?', 'It''s rice.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U4-D2'), 2, 'PEP-G1U4-D2-L2', '更多食物', 'More Food', 'VOCABULARY',
'学习更多食物的英文名称',
ARRAY['认读更多食物单词', '区分不同食物', '能描述食物'],
ARRAY['milk', 'juice', 'cake', 'ice cream'],
ARRAY['I like cake.', 'It''s yummy.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U4-D2'), 3, 'PEP-G1U4-D2-L3', '我喜欢食物', 'I Like Food', 'SPEAKING',
'学习表达对食物的喜好',
ARRAY['学会表达喜好', '学会询问喜好', '能进行简单对话'],
ARRAY['like', 'yummy', 'yucky', 'eat'],
ARRAY['Do you like ...?', 'Yes, I do. / No, I don''t.'],
40);

-- Lesson 1-3 游戏 (简化版)
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L1'), 1, 'PEP-G1U4-D2-L1-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L1'), 2, 'PEP-G1U4-D2-L1-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的食物', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L1'), 3, 'PEP-G1U4-D2-L1-G3', '食物拼写', 'SPELLING', '拼写食物单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L1'), 4, 'PEP-G1U4-D2-L1-G4', '食物分类', 'WORD_MATCH', '将食物按类别分类', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L2'), 1, 'PEP-G1U4-D2-L2-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L2'), 2, 'PEP-G1U4-D2-L2-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的食物', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L2'), 3, 'PEP-G1U4-D2-L2-G3', '食物拼写', 'SPELLING', '拼写食物单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L2'), 4, 'PEP-G1U4-D2-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L3'), 1, 'PEP-G1U4-D2-L3-G1', '表达喜好', 'SPEAKING', '练习表达喜欢和不喜欢食物', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L3'), 2, 'PEP-G1U4-D2-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答喜好', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L3'), 3, 'PEP-G1U4-D2-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-D2-L3'), 4, 'PEP-G1U4-D2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- Unit 5: Drink
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 5, 'PEP-G1U5-D2', '饮料', 'Drink', 1, '下册', 
'学习饮料相关词汇和句型',
ARRAY['认识常见饮料', '学会描述饮料', '学会表达需求'],
ARRAY['water', 'tea', 'coffee', 'cola', 'milk', 'juice', 'drink', 'thirsty'],
ARRAY['What would you like?', 'I''d like ...', 'I''m thirsty.']);

-- Unit 5 Lesson 1-3 (简化版)
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U5-D2'), 1, 'PEP-G1U5-D2-L1', '认识饮料', 'Drinks', 'VOCABULARY',
'学习常见饮料的英文名称',
ARRAY['认读饮料单词', '听懂饮料名称', '能指认饮料'],
ARRAY['water', 'tea', 'coffee', 'cola'],
ARRAY['What''s this?', 'It''s water.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U5-D2'), 2, 'PEP-G1U5-D2-L2', '更多饮料', 'More Drinks', 'VOCABULARY',
'学习更多饮料的英文名称',
ARRAY['认读更多饮料单词', '区分不同饮料', '能描述饮料'],
ARRAY['milk', 'juice', 'drink', 'thirsty'],
ARRAY['I''m thirsty.', 'I want water.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U5-D2'), 3, 'PEP-G1U5-D2-L3', '我想要饮料', 'I Want a Drink', 'SPEAKING',
'学习表达对饮料的需求',
ARRAY['学会表达需求', '学会询问需求', '能进行简单对话'],
ARRAY['would like', 'want', 'please'],
ARRAY['What would you like?', 'I''d like ..., please.'],
40);

-- Lesson 1-3 游戏 (简化版)
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L1'), 1, 'PEP-G1U5-D2-L1-G1', '饮料配对', 'WORD_MATCH', '将饮料单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L1'), 2, 'PEP-G1U5-D2-L1-G2', '听音选饮料', 'LISTENING', '听饮料单词，选择正确的饮料', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L1'), 3, 'PEP-G1U5-D2-L1-G3', '饮料拼写', 'SPELLING', '拼写饮料单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L1'), 4, 'PEP-G1U5-D2-L1-G4', '饮料分类', 'WORD_MATCH', '将饮料按类别分类', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L2'), 1, 'PEP-G1U5-D2-L2-G1', '饮料配对', 'WORD_MATCH', '将饮料单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L2'), 2, 'PEP-G1U5-D2-L2-G2', '听音选饮料', 'LISTENING', '听饮料单词，选择正确的饮料', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L2'), 3, 'PEP-G1U5-D2-L2-G3', '饮料拼写', 'SPELLING', '拼写饮料单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L2'), 4, 'PEP-G1U5-D2-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L3'), 1, 'PEP-G1U5-D2-L3-G1', '表达需求', 'SPEAKING', '练习表达饮料需求', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L3'), 2, 'PEP-G1U5-D2-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答需求', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L3'), 3, 'PEP-G1U5-D2-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-D2-L3'), 4, 'PEP-G1U5-D2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- Unit 6: Clothes
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 6, 'PEP-G1U6-D2', '服装', 'Clothes', 1, '下册', 
'学习服装相关词汇和句型',
ARRAY['认识常见服装', '学会描述服装', '学会表达喜好'],
ARRAY['shirt', 'T-shirt', 'skirt', 'dress', 'coat', 'jacket', 'hat', 'shoe'],
ARRAY['What''s this?', 'It''s a ...', 'I like ...', 'Put on ...']);

-- Unit 6 Lesson 1-3 (简化版)
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U6-D2'), 1, 'PEP-G1U6-D2-L1', '认识服装', 'Clothes', 'VOCABULARY',
'学习常见服装的英文名称',
ARRAY['认读服装单词', '听懂服装名称', '能指认服装'],
ARRAY['shirt', 'T-shirt', 'skirt', 'dress'],
ARRAY['What''s this?', 'It''s a shirt.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U6-D2'), 2, 'PEP-G1U6-D2-L2', '更多服装', 'More Clothes', 'VOCABULARY',
'学习更多服装的英文名称',
ARRAY['认读更多服装单词', '区分不同服装', '能描述服装'],
ARRAY['coat', 'jacket', 'hat', 'shoe'],
ARRAY['Put on your coat.', 'Take off your hat.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U6-D2'), 3, 'PEP-G1U6-D2-L3', '我的服装', 'My Clothes', 'SPEAKING',
'学习描述自己的服装',
ARRAY['学会描述服装', '学会表达喜好', '能进行简单对话'],
ARRAY['wear', 'put on', 'take off'],
ARRAY['I''m wearing a ...', 'I like this dress.'],
40);

-- Lesson 1-3 游戏 (简化版)
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L1'), 1, 'PEP-G1U6-D2-L1-G1', '服装配对', 'WORD_MATCH', '将服装单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L1'), 2, 'PEP-G1U6-D2-L1-G2', '听音选服装', 'LISTENING', '听服装单词，选择正确的服装', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L1'), 3, 'PEP-G1U6-D2-L1-G3', '服装拼写', 'SPELLING', '拼写服装单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L1'), 4, 'PEP-G1U6-D2-L1-G4', '服装分类', 'WORD_MATCH', '将服装按类别分类', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L2'), 1, 'PEP-G1U6-D2-L2-G1', '服装配对', 'WORD_MATCH', '将服装单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L2'), 2, 'PEP-G1U6-D2-L2-G2', '听音选服装', 'LISTENING', '听服装单词，选择正确的服装', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L2'), 3, 'PEP-G1U6-D2-L2-G3', '服装拼写', 'SPELLING', '拼写服装单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L2'), 4, 'PEP-G1U6-D2-L2-G4', '指令练习', 'LISTENING', '听指令执行动作', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L3'), 1, 'PEP-G1U6-D2-L3-G1', '描述服装', 'SPEAKING', '练习描述服装', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L3'), 2, 'PEP-G1U6-D2-L3-G2', '对话练习', 'DIALOGUE', '模拟对话描述服装', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L3'), 3, 'PEP-G1U6-D2-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-D2-L3'), 4, 'PEP-G1U6-D2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);
