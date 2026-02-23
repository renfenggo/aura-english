-- =============================================
-- 人教版新起点二年级上册课程内容
-- =============================================

-- Unit 1: My Family
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 1, 'PEP-G2U1', '我的家庭', 'My Family', 2, '上册', 
'学习家庭成员相关词汇和句型',
ARRAY['认识家庭成员', '学会介绍家人', '学会描述家人'],
ARRAY['family', 'father', 'mother', 'brother', 'sister', 'grandma', 'grandpa', 'uncle', 'aunt'],
ARRAY['This is my family.', 'This is my father.', 'I love my family.']);

-- Unit 1 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U1'), 1, 'PEP-G2U1-L1', '核心家庭成员', 'Core Family Members', 'VOCABULARY',
'学习核心家庭成员的英文名称',
ARRAY['认读家庭成员单词', '听懂家庭成员名称', '能指认家庭成员'],
ARRAY['family', 'father', 'mother', 'brother', 'sister'],
ARRAY['This is my father.', 'This is my mother.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U1'), 2, 'PEP-G2U1-L2', '扩展家庭成员', 'Extended Family Members', 'VOCABULARY',
'学习扩展家庭成员的英文名称',
ARRAY['认读扩展家庭成员单词', '区分不同家庭成员', '能介绍家庭成员'],
ARRAY['grandma', 'grandpa', 'uncle', 'aunt'],
ARRAY['This is my grandma.', 'I love my grandpa.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U1'), 3, 'PEP-G2U1-L3', '介绍家庭', 'Introducing Family', 'SPEAKING',
'学习介绍自己的家庭',
ARRAY['学会介绍家庭', '学会描述家人', '能进行简单对话'],
ARRAY['love', 'my', 'your', 'his', 'her'],
ARRAY['This is my family.', 'I love my family.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L1'), 1, 'PEP-G2U1-L1-G1', '家庭成员配对', 'WORD_MATCH', '将家庭成员单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L1'), 2, 'PEP-G2U1-L1-G2', '听音选成员', 'LISTENING', '听家庭成员单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L1'), 3, 'PEP-G2U1-L1-G3', '单词拼写', 'SPELLING', '拼写家庭成员单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L1'), 4, 'PEP-G2U1-L1-G4', '家庭树', 'WORD_MATCH', '根据家庭树选择正确的成员', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L2'), 1, 'PEP-G2U1-L2-G1', '家庭成员配对', 'WORD_MATCH', '将家庭成员单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L2'), 2, 'PEP-G2U1-L2-G2', '听音选成员', 'LISTENING', '听家庭成员单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L2'), 3, 'PEP-G2U1-L2-G3', '单词拼写', 'SPELLING', '拼写家庭成员单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L2'), 4, 'PEP-G2U1-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L3'), 1, 'PEP-G2U1-L3-G1', '口语练习', 'SPEAKING', '跟读介绍家庭句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L3'), 2, 'PEP-G2U1-L3-G2', '对话练习', 'DIALOGUE', '模拟对话介绍家庭', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L3'), 3, 'PEP-G2U1-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U1-L3'), 4, 'PEP-G2U1-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 2: My Body
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 2, 'PEP-G2U2', '我的身体', 'My Body', 2, '上册', 
'学习身体部位相关词汇和句型',
ARRAY['认识身体部位', '学会描述身体', '学会表达感觉'],
ARRAY['body', 'head', 'arm', 'leg', 'hand', 'foot', 'finger', 'toe'],
ARRAY['This is my body.', 'I have two arms.', 'Touch your head.']);

-- Unit 2 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U2'), 1, 'PEP-G2U2-L1', '主要身体部位', 'Main Body Parts', 'VOCABULARY',
'学习主要身体部位的英文名称',
ARRAY['认读身体部位单词', '听懂身体部位名称', '能指认身体部位'],
ARRAY['body', 'head', 'arm', 'leg'],
ARRAY['This is my head.', 'I have two arms.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U2'), 2, 'PEP-G2U2-L2', '手和脚', 'Hands and Feet', 'VOCABULARY',
'学习手和脚相关词汇',
ARRAY['认读手和脚单词', '区分左右', '能描述手和脚'],
ARRAY['hand', 'foot', 'finger', 'toe'],
ARRAY['I have ten fingers.', 'Touch your toes.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U2'), 3, 'PEP-G2U2-L3', '身体指令', 'Body Commands', 'LISTENING',
'学习听懂和执行身体相关指令',
ARRAY['学会听懂指令', '学会执行动作', '能做出正确反应'],
ARRAY['touch', 'shake', 'clap', 'stamp'],
ARRAY['Touch your head.', 'Clap your hands.', 'Shake your arms.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L1'), 1, 'PEP-G2U2-L1-G1', '身体部位配对', 'WORD_MATCH', '将身体部位单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L1'), 2, 'PEP-G2U2-L1-G2', '听音选部位', 'LISTENING', '听身体部位单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L1'), 3, 'PEP-G2U2-L1-G3', '单词拼写', 'SPELLING', '拼写身体部位单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L1'), 4, 'PEP-G2U2-L1-G4', '身体拼图', 'WORD_MATCH', '将身体部位拼成完整的人', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L2'), 1, 'PEP-G2U2-L2-G1', '手和脚配对', 'WORD_MATCH', '将手和脚单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L2'), 2, 'PEP-G2U2-L2-G2', '听音选部位', 'LISTENING', '听手和脚单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L2'), 3, 'PEP-G2U2-L2-G3', '单词拼写', 'SPELLING', '拼写手和脚单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L2'), 4, 'PEP-G2U2-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L3'), 1, 'PEP-G2U2-L3-G1', '听指令做动作', 'LISTENING', '听指令并点击正确的动作', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L3'), 2, 'PEP-G2U2-L3-G2', '指令排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的指令', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L3'), 3, 'PEP-G2U2-L3-G3', '快速反应', 'LISTENING', '快速执行听到的指令', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U2-L3'), 4, 'PEP-G2U2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 3: Food
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 3, 'PEP-G2U3', '食物', 'Food', 2, '上册', 
'学习食物相关词汇和句型',
ARRAY['认识常见食物', '学会描述食物', '学会表达喜好'],
ARRAY['rice', 'noodles', 'bread', 'egg', 'milk', 'juice', 'chicken', 'fish', 'vegetable', 'fruit'],
ARRAY['What''s this?', 'It''s ...', 'I like ...', 'Do you like ...?', 'Yes, I do. / No, I don''t.']);

-- Unit 3 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U3'), 1, 'PEP-G2U3-L1', '主食和饮料', 'Staple Food and Drinks', 'VOCABULARY',
'学习主食和饮料的英文名称',
ARRAY['认读主食和饮料单词', '听懂食物名称', '能指认食物'],
ARRAY['rice', 'noodles', 'bread', 'milk', 'juice'],
ARRAY['What''s this?', 'It''s rice.', 'I like noodles.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U3'), 2, 'PEP-G2U3-L2', '肉类和蔬菜', 'Meat and Vegetables', 'VOCABULARY',
'学习肉类和蔬菜的英文名称',
ARRAY['认读肉类和蔬菜单词', '区分不同食物', '能描述食物'],
ARRAY['chicken', 'fish', 'vegetable', 'fruit', 'egg'],
ARRAY['I like chicken.', 'Do you like vegetables?'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U3'), 3, 'PEP-G2U3-L3', '表达食物喜好', 'Expressing Food Preferences', 'SPEAKING',
'学习表达对食物的喜好',
ARRAY['学会表达喜好', '学会询问喜好', '能进行简单对话'],
ARRAY['like', 'don''t like', 'yummy', 'yucky'],
ARRAY['Do you like ...?', 'Yes, I do. / No, I don''t.', 'I like ...'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L1'), 1, 'PEP-G2U3-L1-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L1'), 2, 'PEP-G2U3-L1-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L1'), 3, 'PEP-G2U3-L1-G3', '单词拼写', 'SPELLING', '拼写食物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L1'), 4, 'PEP-G2U3-L1-G4', '食物分类', 'WORD_MATCH', '将食物按类别分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L2'), 1, 'PEP-G2U3-L2-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L2'), 2, 'PEP-G2U3-L2-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L2'), 3, 'PEP-G2U3-L2-G3', '单词拼写', 'SPELLING', '拼写食物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L2'), 4, 'PEP-G2U3-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L3'), 1, 'PEP-G2U3-L3-G1', '表达喜好', 'SPEAKING', '练习表达喜欢和不喜欢食物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L3'), 2, 'PEP-G2U3-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答喜好', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L3'), 3, 'PEP-G2U3-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U3-L3'), 4, 'PEP-G2U3-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 4: My Home
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 4, 'PEP-G2U4', '我的家', 'My Home', 2, '上册', 
'学习房间和家具相关词汇和句型',
ARRAY['认识房间', '学会描述房间', '学会描述位置'],
ARRAY['home', 'room', 'bedroom', 'living room', 'kitchen', 'bathroom', 'bed', 'sofa', 'table', 'chair'],
ARRAY['This is my home.', 'Where is ...?', 'It''s in/on/under ...']);

-- Unit 4 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U4'), 1, 'PEP-G2U4-L1', '房间', 'Rooms', 'VOCABULARY',
'学习不同房间的英文名称',
ARRAY['认读房间单词', '听懂房间名称', '能指认房间'],
ARRAY['home', 'room', 'bedroom', 'living room', 'kitchen', 'bathroom'],
ARRAY['This is my bedroom.', 'I sleep in my bedroom.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U4'), 2, 'PEP-G2U4-L2', '家具', 'Furniture', 'VOCABULARY',
'学习家具的英文名称',
ARRAY['认读家具单词', '听懂家具名称', '能指认家具'],
ARRAY['bed', 'sofa', 'table', 'chair', 'desk'],
ARRAY['What''s this?', 'It''s a bed.', 'Where is the sofa?'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U4'), 3, 'PEP-G2U4-L3', '描述位置', 'Describing Positions', 'GRAMMAR',
'学习描述物品位置',
ARRAY['学会使用方位介词', '学会询问位置', '能描述位置'],
ARRAY['in', 'on', 'under', 'behind', 'near'],
ARRAY['Where is the cat?', 'It''s under the table.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L1'), 1, 'PEP-G2U4-L1-G1', '房间配对', 'WORD_MATCH', '将房间单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L1'), 2, 'PEP-G2U4-L1-G2', '听音选房间', 'LISTENING', '听房间单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L1'), 3, 'PEP-G2U4-L1-G3', '单词拼写', 'SPELLING', '拼写房间单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L1'), 4, 'PEP-G2U4-L1-G4', '房间功能', 'WORD_MATCH', '将房间与功能配对', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L2'), 1, 'PEP-G2U4-L2-G1', '家具配对', 'WORD_MATCH', '将家具单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L2'), 2, 'PEP-G2U4-L2-G2', '听音选家具', 'LISTENING', '听家具单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L2'), 3, 'PEP-G2U4-L2-G3', '单词拼写', 'SPELLING', '拼写家具单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L2'), 4, 'PEP-G2U4-L2-G4', '家具分类', 'WORD_MATCH', '将家具按房间分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L3'), 1, 'PEP-G2U4-L3-G1', '位置练习', 'GRAMMAR', '选择正确的方位介词', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L3'), 2, 'PEP-G2U4-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L3'), 3, 'PEP-G2U4-L3-G3', '对话练习', 'DIALOGUE', '模拟对话询问和回答位置', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U4-L3'), 4, 'PEP-G2U4-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 5: Seasons
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 5, 'PEP-G2U5', '季节', 'Seasons', 2, '上册', 
'学习季节相关词汇和句型',
ARRAY['认识四季', '学会描述季节', '学会表达喜好'],
ARRAY['spring', 'summer', 'autumn', 'winter', 'season', 'warm', 'hot', 'cool', 'cold'],
ARRAY['What season is it?', 'It''s spring.', 'I like summer.']);

-- Unit 5 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U5'), 1, 'PEP-G2U5-L1', '四季', 'Four Seasons', 'VOCABULARY',
'学习四季的英文名称',
ARRAY['认读四季单词', '听懂季节名称', '能指认季节'],
ARRAY['spring', 'summer', 'autumn', 'winter', 'season'],
ARRAY['What season is it?', 'It''s spring.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U5'), 2, 'PEP-G2U5-L2', '季节特征', 'Season Features', 'VOCABULARY',
'学习季节特征相关词汇',
ARRAY['认读季节特征单词', '区分不同季节', '能描述季节'],
ARRAY['warm', 'hot', 'cool', 'cold', 'sunny', 'rainy', 'snowy'],
ARRAY['Spring is warm.', 'Summer is hot.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U5'), 3, 'PEP-G2U5-L3', '喜欢的季节', 'Favourite Seasons', 'SPEAKING',
'学习表达对季节的喜好',
ARRAY['学会表达喜好', '学会询问喜好', '能进行简单对话'],
ARRAY['like', 'favourite', 'best', 'why'],
ARRAY['What''s your favourite season?', 'I like summer best.', 'Why?'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L1'), 1, 'PEP-G2U5-L1-G1', '季节配对', 'WORD_MATCH', '将季节单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L1'), 2, 'PEP-G2U5-L1-G2', '听音选季节', 'LISTENING', '听季节单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L1'), 3, 'PEP-G2U5-L1-G3', '单词拼写', 'SPELLING', '拼写季节单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L1'), 4, 'PEP-G2U5-L1-G4', '季节排序', 'WORD_MATCH', '将季节按时间顺序排列', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L2'), 1, 'PEP-G2U5-L2-G1', '特征配对', 'WORD_MATCH', '将季节特征与季节配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L2'), 2, 'PEP-G2U5-L2-G2', '听音选特征', 'LISTENING', '听季节特征，选择正确的季节', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L2'), 3, 'PEP-G2U5-L2-G3', '单词拼写', 'SPELLING', '拼写季节特征单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L2'), 4, 'PEP-G2U5-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L3'), 1, 'PEP-G2U5-L3-G1', '表达喜好', 'SPEAKING', '练习表达喜欢的季节', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L3'), 2, 'PEP-G2U5-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答喜好', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L3'), 3, 'PEP-G2U5-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U5-L3'), 4, 'PEP-G2U5-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 6: Holidays
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 6, 'PEP-G2U6', '节日', 'Holidays', 2, '上册', 
'学习节日相关词汇和句型',
ARRAY['认识节日', '学会描述节日', '学会表达祝福'],
ARRAY['holiday', 'New Year', 'birthday', 'Children''s Day', 'Christmas', 'happy', 'party', 'gift'],
ARRAY['Happy New Year!', 'Happy birthday!', 'Merry Christmas!']);

-- Unit 6 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U6'), 1, 'PEP-G2U6-L1', '认识节日', 'Holidays', 'VOCABULARY',
'学习常见节日的英文名称',
ARRAY['认读节日单词', '听懂节日名称', '能指认节日'],
ARRAY['holiday', 'New Year', 'birthday', 'Children''s Day'],
ARRAY['What holiday is it?', 'It''s New Year.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U6'), 2, 'PEP-G2U6-L2', '更多节日', 'More Holidays', 'VOCABULARY',
'学习更多节日的英文名称',
ARRAY['认读更多节日单词', '区分不同节日', '能描述节日'],
ARRAY['Christmas', 'Teachers'' Day', 'Mother''s Day', 'Father''s Day'],
ARRAY['Merry Christmas!', 'Happy Teachers'' Day!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G2U6'), 3, 'PEP-G2U6-L3', '节日祝福', 'Holiday Greetings', 'SPEAKING',
'学习表达节日祝福',
ARRAY['学会表达祝福', '学会回应祝福', '能进行简单对话'],
ARRAY['happy', 'merry', 'best', 'wish'],
ARRAY['Happy New Year!', 'Happy birthday!', 'Best wishes!'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L1'), 1, 'PEP-G2U6-L1-G1', '节日配对', 'WORD_MATCH', '将节日单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L1'), 2, 'PEP-G2U6-L1-G2', '听音选节日', 'LISTENING', '听节日单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L1'), 3, 'PEP-G2U6-L1-G3', '单词拼写', 'SPELLING', '拼写节日单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L1'), 4, 'PEP-G2U6-L1-G4', '节日时间', 'WORD_MATCH', '将节日与时间配对', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L2'), 1, 'PEP-G2U6-L2-G1', '节日配对', 'WORD_MATCH', '将节日单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L2'), 2, 'PEP-G2U6-L2-G2', '听音选节日', 'LISTENING', '听节日单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L2'), 3, 'PEP-G2U6-L2-G3', '单词拼写', 'SPELLING', '拼写节日单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L2'), 4, 'PEP-G2U6-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L3'), 1, 'PEP-G2U6-L3-G1', '祝福语配对', 'WORD_MATCH', '将祝福语与节日配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L3'), 2, 'PEP-G2U6-L3-G2', '对话练习', 'DIALOGUE', '模拟对话表达和回应祝福', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L3'), 3, 'PEP-G2U6-L3-G3', '口语练习', 'SPEAKING', '跟读祝福用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G2U6-L3'), 4, 'PEP-G2U6-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);
