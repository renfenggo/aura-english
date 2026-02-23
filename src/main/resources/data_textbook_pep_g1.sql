-- =============================================
-- 人教版新起点一年级上册课程内容
-- =============================================

-- 插入教材版本
INSERT INTO textbook_editions (edition_code, edition_name, publisher, description) VALUES
('PEP', '人教版新起点', '人民教育出版社', '人教版新起点小学英语教材，一年级起点'),
('SU', '苏教译林版', '江苏凤凰教育出版社', '苏教译林版小学英语教材')
ON CONFLICT (edition_code) DO NOTHING;

-- =============================================
-- 一年级上册
-- =============================================

-- Unit 1: School
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 1, 'PEP-G1U1', '学校', 'School', 1, '上册', 
'学习学校相关词汇和句型',
ARRAY['认识学校物品', '学会介绍学校物品', '学会询问物品名称'],
ARRAY['book', 'ruler', 'pencil', 'schoolbag', 'teacher', 'school'],
ARRAY['What''s this?', 'It''s a ...', 'I have a ...']);

-- Unit 1 Lesson 1
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U1'), 1, 'PEP-G1U1-L1', '认识学习用品', 'School Supplies', 'VOCABULARY',
'学习常见学习用品的英文名称',
ARRAY['认读学习用品单词', '听懂学习用品名称', '能指认学习用品'],
ARRAY['book', 'ruler', 'pencil', 'schoolbag'],
ARRAY['What''s this?', 'It''s a book.'],
40);

-- Lesson 1 游戏 1: 单词图片配对
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L1'), 1, 'PEP-G1U1-L1-G1', '单词图片配对', 'WORD_MATCH',
'将单词与对应的图片配对',
1, 120, 100, 60, 5, 10, 5);

-- Lesson 1 游戏 2: 听音选图
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L1'), 2, 'PEP-G1U1-L1-G2', '听音选图', 'LISTENING',
'听单词发音，选择正确的图片',
1, 90, 100, 60, 5, 10, 5);

-- Lesson 1 游戏 3: 单词拼写
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L1'), 3, 'PEP-G1U1-L1-G3', '单词拼写', 'SPELLING',
'根据图片提示拼写单词',
1, 180, 100, 60, 6, 12, 6);

-- Lesson 1 游戏 4: 单词消消乐
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L1'), 4, 'PEP-G1U1-L1-G4', '单词消消乐', 'WORD_MATCH',
'找到相同的单词配对消除',
1, 150, 100, 60, 5, 10, 5);

-- Unit 1 Lesson 2
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U1'), 2, 'PEP-G1U1-L2', '询问物品名称', 'Asking About Objects', 'SPEAKING',
'学习询问和回答物品名称的句型',
ARRAY['学会询问物品名称', '学会回答物品名称', '能在实际情境中运用'],
ARRAY['teacher', 'school', 'desk', 'chair'],
ARRAY['What''s this?', 'It''s a ...', 'Is this a ...?'],
40);

-- Lesson 2 游戏 1: 情景对话
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L2'), 1, 'PEP-G1U1-L2-G1', '情景对话', 'DIALOGUE',
'模拟真实情景进行对话练习',
1, 180, 100, 60, 6, 12, 6);

-- Lesson 2 游戏 2: 句子排序
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L2'), 2, 'PEP-G1U1-L2-G2', '句子排序', 'SENTENCE_BUILD',
'将打乱的单词排列成正确的句子',
1, 120, 100, 60, 5, 10, 5);

-- Lesson 2 游戏 3: 角色扮演
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L2'), 3, 'PEP-G1U1-L2-G3', '角色扮演', 'SPEAKING',
'扮演不同角色进行对话',
1, 200, 100, 60, 7, 15, 8);

-- Unit 1 Lesson 3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U1'), 3, 'PEP-G1U1-L3', '我的学习用品', 'My School Supplies', 'READING',
'学习描述自己的学习用品',
ARRAY['学会描述自己的物品', '学会表达拥有', '能阅读简单短文'],
ARRAY['I', 'have', 'my', 'your'],
ARRAY['I have a book.', 'This is my pencil.'],
40);

-- Lesson 3 游戏 1: 阅读理解
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L3'), 1, 'PEP-G1U1-L3-G1', '阅读理解', 'READING',
'阅读短文并回答问题',
1, 180, 100, 60, 6, 12, 6);

-- Lesson 3 游戏 2: 句子填空
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L3'), 2, 'PEP-G1U1-L3-G2', '句子填空', 'GRAMMAR',
'根据提示完成句子',
1, 120, 100, 60, 5, 10, 5);

-- Lesson 3 游戏 3: 看图说话
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L3'), 3, 'PEP-G1U1-L3-G3', '看图说话', 'SPEAKING',
'根据图片描述物品',
1, 150, 100, 60, 6, 12, 6);

-- Lesson 3 游戏 4: 综合练习
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U1-L3'), 4, 'PEP-G1U1-L3-G4', '综合练习', 'WORD_MATCH',
'综合运用本课所学知识',
1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 2: Face
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 2, 'PEP-G1U2', '脸部', 'Face', 1, '上册', 
'学习脸部器官相关词汇和句型',
ARRAY['认识脸部器官', '学会描述脸部', '学会表达感觉'],
ARRAY['face', 'eye', 'ear', 'nose', 'mouth', 'hair'],
ARRAY['This is my face.', 'I have two eyes.', 'Touch your nose.']);

-- Unit 2 Lesson 1
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U2'), 1, 'PEP-G1U2-L1', '认识脸部器官', 'Face Parts', 'VOCABULARY',
'学习脸部器官的英文名称',
ARRAY['认读脸部器官单词', '听懂器官名称', '能指认器官'],
ARRAY['face', 'eye', 'ear', 'nose', 'mouth'],
ARRAY['This is my face.', 'Touch your nose.'],
40);

-- Lesson 1 游戏 1: 单词图片配对
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L1'), 1, 'PEP-G1U2-L1-G1', '脸部器官配对', 'WORD_MATCH',
'将脸部器官单词与图片配对',
1, 120, 100, 60, 5, 10, 5);

-- Lesson 1 游戏 2: 听音指认
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L1'), 2, 'PEP-G1U2-L1-G2', '听音指认', 'LISTENING',
'听单词发音，点击正确的脸部器官',
1, 90, 100, 60, 5, 10, 5);

-- Lesson 1 游戏 3: 拼写练习
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L1'), 3, 'PEP-G1U2-L1-G3', '器官拼写', 'SPELLING',
'根据图片拼写脸部器官单词',
1, 180, 100, 60, 6, 12, 6);

-- Lesson 1 游戏 4: 快速反应
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L1'), 4, 'PEP-G1U2-L1-G4', '快速反应', 'LISTENING',
'快速点击听到的脸部器官',
1, 60, 100, 60, 5, 10, 5);

-- Unit 2 Lesson 2
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U2'), 2, 'PEP-G1U2-L2', '描述脸部', 'Describing Face', 'SPEAKING',
'学习描述脸部特征',
ARRAY['学会描述脸部', '学会使用形容词', '能介绍自己的脸'],
ARRAY['big', 'small', 'long', 'short', 'hair'],
ARRAY['I have big eyes.', 'My nose is small.'],
40);

-- Lesson 2 游戏 1: 句子构建
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L2'), 1, 'PEP-G1U2-L2-G1', '句子构建', 'SENTENCE_BUILD',
'用给定的单词构建描述脸部的句子',
1, 150, 100, 60, 6, 12, 6);

-- Lesson 2 游戏 2: 口语练习
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L2'), 2, 'PEP-G1U2-L2-G2', '口语练习', 'SPEAKING',
'跟读句子，练习发音',
1, 180, 100, 60, 6, 12, 6);

-- Lesson 2 游戏 3: 描述游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L2'), 3, 'PEP-G1U2-L2-G3', '描述游戏', 'SPEAKING',
'根据图片描述脸部特征',
1, 200, 100, 60, 7, 15, 8);

-- Unit 2 Lesson 3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U2'), 3, 'PEP-G1U2-L3', '脸部指令', 'Face Commands', 'LISTENING',
'学习听懂和执行脸部相关指令',
ARRAY['学会听懂指令', '学会执行动作', '能做出正确反应'],
ARRAY['touch', 'close', 'open', 'your'],
ARRAY['Touch your nose.', 'Close your eyes.', 'Open your mouth.'],
40);

-- Lesson 3 游戏 1: 听指令做动作
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L3'), 1, 'PEP-G1U2-L3-G1', '听指令做动作', 'LISTENING',
'听指令并点击正确的动作',
1, 120, 100, 60, 5, 10, 5);

-- Lesson 3 游戏 2: 指令排序
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L3'), 2, 'PEP-G1U2-L3-G2', '指令排序', 'SENTENCE_BUILD',
'将打乱的单词排列成正确的指令',
1, 150, 100, 60, 6, 12, 6);

-- Lesson 3 游戏 3: 快速反应
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L3'), 3, 'PEP-G1U2-L3-G3', '快速反应', 'LISTENING',
'快速执行听到的指令',
1, 90, 100, 60, 5, 10, 5);

-- Lesson 3 游戏 4: 综合挑战
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U2-L3'), 4, 'PEP-G1U2-L3-G4', '综合挑战', 'WORD_MATCH',
'综合运用本单元所学知识',
1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 3: Animals
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 3, 'PEP-G1U3', '动物', 'Animals', 1, '上册', 
'学习动物相关词汇和句型',
ARRAY['认识常见动物', '学会描述动物', '学会表达喜好'],
ARRAY['cat', 'dog', 'bird', 'fish', 'monkey', 'tiger', 'lion', 'elephant'],
ARRAY['What''s this?', 'It''s a ...', 'I like ...', 'Do you like ...?']);

-- Unit 3 Lesson 1
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U3'), 1, 'PEP-G1U3-L1', '认识动物', 'Animals', 'VOCABULARY',
'学习常见动物的英文名称',
ARRAY['认读动物单词', '听懂动物名称', '能指认动物'],
ARRAY['cat', 'dog', 'bird', 'fish'],
ARRAY['What''s this?', 'It''s a cat.'],
40);

-- Lesson 1 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L1'), 1, 'PEP-G1U3-L1-G1', '动物图片配对', 'WORD_MATCH', '将动物单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L1'), 2, 'PEP-G1U3-L1-G2', '听音辨动物', 'LISTENING', '听动物叫声或单词，选择正确的动物', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L1'), 3, 'PEP-G1U3-L1-G3', '动物拼写', 'SPELLING', '根据图片拼写动物单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L1'), 4, 'PEP-G1U3-L1-G4', '动物消消乐', 'WORD_MATCH', '找到相同的动物单词配对消除', 1, 150, 100, 60, 5, 10, 5);

-- Unit 3 Lesson 2
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U3'), 2, 'PEP-G1U3-L2', '更多动物', 'More Animals', 'VOCABULARY',
'学习更多动物的英文名称',
ARRAY['认读更多动物单词', '区分不同动物', '能描述动物特征'],
ARRAY['monkey', 'tiger', 'lion', 'elephant'],
ARRAY['Look at the monkey!', 'It''s big.'],
40);

-- Lesson 2 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L2'), 1, 'PEP-G1U3-L2-G1', '动物配对', 'WORD_MATCH', '将动物单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L2'), 2, 'PEP-G1U3-L2-G2', '听音选动物', 'LISTENING', '听单词发音，选择正确的动物', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L2'), 3, 'PEP-G1U3-L2-G3', '动物特征', 'READING', '阅读动物描述，选择正确的动物', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L2'), 4, 'PEP-G1U3-L2-G4', '动物分类', 'WORD_MATCH', '将动物按特征分类', 1, 150, 100, 60, 5, 10, 5);

-- Unit 3 Lesson 3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U3'), 3, 'PEP-G1U3-L3', '我喜欢动物', 'I Like Animals', 'SPEAKING',
'学习表达对动物的喜好',
ARRAY['学会表达喜好', '学会询问喜好', '能进行简单对话'],
ARRAY['like', 'don''t like', 'cute', 'scary'],
ARRAY['I like cats.', 'Do you like dogs?', 'Yes, I do. / No, I don''t.'],
40);

-- Lesson 3 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L3'), 1, 'PEP-G1U3-L3-G1', '表达喜好', 'SPEAKING', '练习表达喜欢和不喜欢的动物', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L3'), 2, 'PEP-G1U3-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答喜好', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L3'), 3, 'PEP-G1U3-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U3-L3'), 4, 'PEP-G1U3-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 4: Numbers
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 4, 'PEP-G1U4', '数字', 'Numbers', 1, '上册', 
'学习数字1-10和相关句型',
ARRAY['认读数字1-10', '学会数数', '学会询问数量'],
ARRAY['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'],
ARRAY['How many ...?', 'I see ...', 'One, two, three...']);

-- Unit 4 Lesson 1
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U4'), 1, 'PEP-G1U4-L1', '数字1-5', 'Numbers 1-5', 'VOCABULARY',
'学习数字1-5',
ARRAY['认读数字1-5', '听懂数字', '能数数'],
ARRAY['one', 'two', 'three', 'four', 'five'],
ARRAY['How many?', 'One, two, three...'],
40);

-- Lesson 1 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L1'), 1, 'PEP-G1U4-L1-G1', '数字配对', 'WORD_MATCH', '将数字单词与数字配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L1'), 2, 'PEP-G1U4-L1-G2', '听音选数字', 'LISTENING', '听数字发音，选择正确的数字', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L1'), 3, 'PEP-G1U4-L1-G3', '数数游戏', 'LISTENING', '数一数有多少个物品', 1, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L1'), 4, 'PEP-G1U4-L1-G4', '数字拼写', 'SPELLING', '拼写数字单词', 1, 180, 100, 60, 6, 12, 6);

-- Unit 4 Lesson 2
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U4'), 2, 'PEP-G1U4-L2', '数字6-10', 'Numbers 6-10', 'VOCABULARY',
'学习数字6-10',
ARRAY['认读数字6-10', '听懂数字', '能数数'],
ARRAY['six', 'seven', 'eight', 'nine', 'ten'],
ARRAY['How many ... do you see?', 'I see ...'],
40);

-- Lesson 2 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L2'), 1, 'PEP-G1U4-L2-G1', '数字配对', 'WORD_MATCH', '将数字单词与数字配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L2'), 2, 'PEP-G1U4-L2-G2', '听音选数字', 'LISTENING', '听数字发音，选择正确的数字', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L2'), 3, 'PEP-G1U4-L2-G3', '数数游戏', 'LISTENING', '数一数有多少个物品', 1, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L2'), 4, 'PEP-G1U4-L2-G4', '数字拼写', 'SPELLING', '拼写数字单词', 1, 180, 100, 60, 6, 12, 6);

-- Unit 4 Lesson 3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U4'), 3, 'PEP-G1U4-L3', '询问数量', 'Asking About Numbers', 'SPEAKING',
'学习询问和回答数量',
ARRAY['学会询问数量', '学会回答数量', '能在实际情境中运用'],
ARRAY['how many', 'see', 'count'],
ARRAY['How many ... do you see?', 'I see ...'],
40);

-- Lesson 3 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L3'), 1, 'PEP-G1U4-L3-G1', '对话练习', 'DIALOGUE', '模拟对话询问和回答数量', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L3'), 2, 'PEP-G1U4-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L3'), 3, 'PEP-G1U4-L3-G3', '看图说话', 'SPEAKING', '根据图片描述数量', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U4-L3'), 4, 'PEP-G1U4-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 5: Colours
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 5, 'PEP-G1U5', '颜色', 'Colours', 1, '上册', 
'学习颜色相关词汇和句型',
ARRAY['认识颜色', '学会描述颜色', '学会询问颜色'],
ARRAY['red', 'blue', 'yellow', 'green', 'orange', 'purple', 'pink', 'brown', 'black', 'white'],
ARRAY['What colour is it?', 'It''s ...', 'I like ...']);

-- Unit 5 Lesson 1
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U5'), 1, 'PEP-G1U5-L1', '认识颜色', 'Colours', 'VOCABULARY',
'学习常见颜色的英文名称',
ARRAY['认读颜色单词', '听懂颜色名称', '能指认颜色'],
ARRAY['red', 'blue', 'yellow', 'green', 'orange'],
ARRAY['What colour is it?', 'It''s red.'],
40);

-- Lesson 1 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L1'), 1, 'PEP-G1U5-L1-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与颜色配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L1'), 2, 'PEP-G1U5-L1-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的颜色', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L1'), 3, 'PEP-G1U5-L1-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L1'), 4, 'PEP-G1U5-L1-G4', '颜色涂色', 'WORD_MATCH', '根据单词给图片涂色', 1, 200, 100, 60, 6, 12, 6);

-- Unit 5 Lesson 2
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U5'), 2, 'PEP-G1U5-L2', '更多颜色', 'More Colours', 'VOCABULARY',
'学习更多颜色的英文名称',
ARRAY['认读更多颜色单词', '区分不同颜色', '能描述物品颜色'],
ARRAY['purple', 'pink', 'brown', 'black', 'white'],
ARRAY['What colour is the ...?', 'It''s ...'],
40);

-- Lesson 2 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L2'), 1, 'PEP-G1U5-L2-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与颜色配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L2'), 2, 'PEP-G1U5-L2-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的颜色', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L2'), 3, 'PEP-G1U5-L2-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L2'), 4, 'PEP-G1U5-L2-G4', '颜色分类', 'WORD_MATCH', '将物品按颜色分类', 1, 150, 100, 60, 5, 10, 5);

-- Unit 5 Lesson 3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U5'), 3, 'PEP-G1U5-L3', '描述颜色', 'Describing Colours', 'SPEAKING',
'学习描述物品的颜色',
ARRAY['学会描述颜色', '学会询问颜色', '能进行简单对话'],
ARRAY['colour', 'like', 'favourite'],
ARRAY['What colour do you like?', 'I like ...', 'My favourite colour is ...'],
40);

-- Lesson 3 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L3'), 1, 'PEP-G1U5-L3-G1', '对话练习', 'DIALOGUE', '模拟对话询问和回答颜色喜好', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L3'), 2, 'PEP-G1U5-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L3'), 3, 'PEP-G1U5-L3-G3', '看图说话', 'SPEAKING', '根据图片描述颜色', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U5-L3'), 4, 'PEP-G1U5-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 6: Fruit
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 6, 'PEP-G1U6', '水果', 'Fruit', 1, '上册', 
'学习水果相关词汇和句型',
ARRAY['认识常见水果', '学会描述水果', '学会表达喜好'],
ARRAY['apple', 'banana', 'orange', 'pear', 'grape', 'watermelon', 'strawberry'],
ARRAY['What''s this?', 'It''s an apple.', 'Do you like ...?', 'I like ...']);

-- Unit 6 Lesson 1
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U6'), 1, 'PEP-G1U6-L1', '认识水果', 'Fruit', 'VOCABULARY',
'学习常见水果的英文名称',
ARRAY['认读水果单词', '听懂水果名称', '能指认水果'],
ARRAY['apple', 'banana', 'orange', 'pear'],
ARRAY['What''s this?', 'It''s an apple.'],
40);

-- Lesson 1 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L1'), 1, 'PEP-G1U6-L1-G1', '水果配对', 'WORD_MATCH', '将水果单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L1'), 2, 'PEP-G1U6-L1-G2', '听音选水果', 'LISTENING', '听水果单词，选择正确的水果', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L1'), 3, 'PEP-G1U6-L1-G3', '水果拼写', 'SPELLING', '拼写水果单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L1'), 4, 'PEP-G1U6-L1-G4', '水果消消乐', 'WORD_MATCH', '找到相同的水果单词配对消除', 1, 150, 100, 60, 5, 10, 5);

-- Unit 6 Lesson 2
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U6'), 2, 'PEP-G1U6-L2', '更多水果', 'More Fruit', 'VOCABULARY',
'学习更多水果的英文名称',
ARRAY['认读更多水果单词', '区分不同水果', '能描述水果特征'],
ARRAY['grape', 'watermelon', 'strawberry', 'peach'],
ARRAY['I like grapes.', 'They are sweet.'],
40);

-- Lesson 2 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L2'), 1, 'PEP-G1U6-L2-G1', '水果配对', 'WORD_MATCH', '将水果单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L2'), 2, 'PEP-G1U6-L2-G2', '听音选水果', 'LISTENING', '听水果单词，选择正确的水果', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L2'), 3, 'PEP-G1U6-L2-G3', '水果特征', 'READING', '阅读水果描述，选择正确的水果', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L2'), 4, 'PEP-G1U6-L2-G4', '水果分类', 'WORD_MATCH', '将水果按特征分类', 1, 150, 100, 60, 5, 10, 5);

-- Unit 6 Lesson 3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G1U6'), 3, 'PEP-G1U6-L3', '我喜欢水果', 'I Like Fruit', 'SPEAKING',
'学习表达对水果的喜好',
ARRAY['学会表达喜好', '学会询问喜好', '能进行简单对话'],
ARRAY['like', 'don''t like', 'yummy', 'yucky'],
ARRAY['Do you like apples?', 'Yes, I do. / No, I don''t.', 'I like bananas.'],
40);

-- Lesson 3 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L3'), 1, 'PEP-G1U6-L3-G1', '表达喜好', 'SPEAKING', '练习表达喜欢和不喜欢的水果', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L3'), 2, 'PEP-G1U6-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答喜好', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L3'), 3, 'PEP-G1U6-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G1U6-L3'), 4, 'PEP-G1U6-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);
