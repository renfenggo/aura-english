-- =============================================
-- 苏教译林版二年级上册课程内容
-- =============================================

-- Unit 1: She's my aunt
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 1, 'SU-G2U1', '她是我的阿姨', 'She''s My Aunt', 2, '上册', 
'学习家庭成员相关词汇和句型',
ARRAY['认识家庭成员', '学会介绍家人', '学会使用人称代词'],
ARRAY['aunt', 'uncle', 'cousin', 'she', 'he', 'my', 'your', 'his', 'her'],
ARRAY['She''s my aunt.', 'He''s my uncle.', 'Who''s she?', 'Who''s he?']);

-- Unit 1 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U1'), 1, 'SU-G2U1-L1', '介绍女性家庭成员', 'Introducing Female Family Members', 'SPEAKING',
'学习介绍女性家庭成员',
ARRAY['学会使用she', '学会介绍女性家人', '能正确使用称呼'],
ARRAY['she', 'aunt', 'cousin', 'her'],
ARRAY['She''s my aunt.', 'Who''s she?', 'She''s my cousin.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U1'), 2, 'SU-G2U1-L2', '介绍男性家庭成员', 'Introducing Male Family Members', 'SPEAKING',
'学习介绍男性家庭成员',
ARRAY['学会使用he', '学会介绍男性家人', '能正确使用称呼'],
ARRAY['he', 'uncle', 'cousin', 'his'],
ARRAY['He''s my uncle.', 'Who''s he?', 'He''s my cousin.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U1'), 3, 'SU-G2U1-L3', '询问家庭成员', 'Asking About Family Members', 'SPEAKING',
'学习询问家庭成员',
ARRAY['学会询问家庭成员', '学会回答问题', '能进行简单对话'],
ARRAY['who', 'is', 'who''s'],
ARRAY['Who''s she?', 'She''s my aunt.', 'Who''s he?', 'He''s my uncle.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L1'), 1, 'SU-G2U1-L1-G1', '家庭成员配对', 'WORD_MATCH', '将家庭成员单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L1'), 2, 'SU-G2U1-L1-G2', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L1'), 3, 'SU-G2U1-L1-G3', '口语练习', 'SPEAKING', '跟读介绍句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L1'), 4, 'SU-G2U1-L1-G4', '角色扮演', 'DIALOGUE', '扮演不同角色介绍家人', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L2'), 1, 'SU-G2U1-L2-G1', '家庭成员配对', 'WORD_MATCH', '将家庭成员单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L2'), 2, 'SU-G2U1-L2-G2', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L2'), 3, 'SU-G2U1-L2-G3', '口语练习', 'SPEAKING', '跟读介绍句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L2'), 4, 'SU-G2U1-L2-G4', '情景对话', 'DIALOGUE', '模拟介绍家人的情景', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L3'), 1, 'SU-G2U1-L3-G1', '问答练习', 'GRAMMAR', '选择正确的回答', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L3'), 2, 'SU-G2U1-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L3'), 3, 'SU-G2U1-L3-G3', '对话练习', 'DIALOGUE', '模拟对话询问和回答', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U1-L3'), 4, 'SU-G2U1-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 2: I have a rabbit
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 2, 'SU-G2U2', '我有一只兔子', 'I Have a Rabbit', 2, '上册', 
'学习宠物相关词汇和句型',
ARRAY['认识常见宠物', '学会描述宠物', '学会表达拥有'],
ARRAY['rabbit', 'dog', 'cat', 'hamster', 'parrot', 'have', 'has', 'pet', 'cute', 'lovely'],
ARRAY['I have a rabbit.', 'It''s cute.', 'Do you have a pet?', 'Yes, I do. / No, I don''t.']);

-- Unit 2 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U2'), 1, 'SU-G2U2-L1', '认识宠物', 'Pets', 'VOCABULARY',
'学习常见宠物的英文名称',
ARRAY['认读宠物单词', '听懂宠物名称', '能指认宠物'],
ARRAY['rabbit', 'dog', 'cat', 'hamster', 'parrot'],
ARRAY['I have a rabbit.', 'It''s cute.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U2'), 2, 'SU-G2U2-L2', '描述宠物', 'Describing Pets', 'VOCABULARY',
'学习描述宠物的词汇',
ARRAY['认读描述词汇', '学会描述宠物', '能表达感受'],
ARRAY['cute', 'lovely', 'big', 'small', 'beautiful'],
ARRAY['It''s cute.', 'It''s lovely.', 'It''s so beautiful!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U2'), 3, 'SU-G2U2-L3', '询问宠物', 'Asking About Pets', 'SPEAKING',
'学习询问和回答宠物',
ARRAY['学会询问宠物', '学会回答问题', '能进行简单对话'],
ARRAY['have', 'has', 'do', 'does', 'pet'],
ARRAY['Do you have a pet?', 'Yes, I do.', 'No, I don''t.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L1'), 1, 'SU-G2U2-L1-G1', '宠物配对', 'WORD_MATCH', '将宠物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L1'), 2, 'SU-G2U2-L1-G2', '听音选宠物', 'LISTENING', '听宠物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L1'), 3, 'SU-G2U2-L1-G3', '宠物拼写', 'SPELLING', '拼写宠物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L1'), 4, 'SU-G2U2-L1-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L2'), 1, 'SU-G2U2-L2-G1', '形容词配对', 'WORD_MATCH', '将形容词与宠物配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L2'), 2, 'SU-G2U2-L2-G2', '听音选形容词', 'LISTENING', '听形容词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L2'), 3, 'SU-G2U2-L2-G3', '形容词拼写', 'SPELLING', '拼写形容词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L2'), 4, 'SU-G2U2-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L3'), 1, 'SU-G2U2-L3-G1', '问答练习', 'GRAMMAR', '选择正确的回答', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L3'), 2, 'SU-G2U2-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L3'), 3, 'SU-G2U2-L3-G3', '对话练习', 'DIALOGUE', '模拟对话询问和回答宠物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U2-L3'), 4, 'SU-G2U2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 3: It has a short tail
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 3, 'SU-G2U3', '它有一条短尾巴', 'It Has a Short Tail', 2, '上册', 
'学习动物特征相关词汇和句型',
ARRAY['认识动物特征', '学会描述动物', '学会使用have/has'],
ARRAY['tail', 'long', 'short', 'big', 'small', 'ear', 'eye', 'nose', 'mouth', 'leg'],
ARRAY['It has a long tail.', 'It has big ears.', 'Look at the rabbit.']);

-- Unit 3 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U3'), 1, 'SU-G2U3-L1', '动物身体部位', 'Animal Body Parts', 'VOCABULARY',
'学习动物身体部位的英文名称',
ARRAY['认读身体部位单词', '听懂部位名称', '能指认部位'],
ARRAY['tail', 'ear', 'eye', 'nose', 'mouth', 'leg'],
ARRAY['It has a tail.', 'Look at its ears.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U3'), 2, 'SU-G2U3-L2', '描述动物特征', 'Describing Animal Features', 'VOCABULARY',
'学习描述动物特征的词汇',
ARRAY['认读形容词', '学会描述特征', '能使用have/has'],
ARRAY['long', 'short', 'big', 'small'],
ARRAY['It has a long tail.', 'It has big ears.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U3'), 3, 'SU-G2U3-L3', '描述动物', 'Describing Animals', 'SPEAKING',
'学习描述动物',
ARRAY['学会描述动物', '学会使用have/has', '能进行简单对话'],
ARRAY['look', 'at', 'it', 'has', 'have'],
ARRAY['Look at the rabbit.', 'It has long ears.', 'It has a short tail.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L1'), 1, 'SU-G2U3-L1-G1', '身体部位配对', 'WORD_MATCH', '将身体部位单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L1'), 2, 'SU-G2U3-L1-G2', '听音选部位', 'LISTENING', '听身体部位单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L1'), 3, 'SU-G2U3-L1-G3', '部位拼写', 'SPELLING', '拼写身体部位单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L1'), 4, 'SU-G2U3-L1-G4', '动物拼图', 'WORD_MATCH', '将身体部位拼成完整的动物', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L2'), 1, 'SU-G2U3-L2-G1', '形容词配对', 'WORD_MATCH', '将形容词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L2'), 2, 'SU-G2U3-L2-G2', '听音选形容词', 'LISTENING', '听形容词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L2'), 3, 'SU-G2U3-L2-G3', '形容词拼写', 'SPELLING', '拼写形容词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L2'), 4, 'SU-G2U3-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L3'), 1, 'SU-G2U3-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L3'), 2, 'SU-G2U3-L3-G2', '口语练习', 'SPEAKING', '跟读描述句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L3'), 3, 'SU-G2U3-L3-G3', '对话练习', 'DIALOGUE', '模拟对话描述动物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U3-L3'), 4, 'SU-G2U3-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 4-6 (简化版)
-- =============================================

-- Unit 4: Autumn
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 4, 'SU-G2U4', '秋天', 'Autumn', 2, '上册', 
'学习秋天相关词汇和句型',
ARRAY['认识秋天特征', '学会描述季节', '学会表达喜好'],
ARRAY['autumn', 'cool', 'leaf', 'leaves', 'yellow', 'orange', 'fall', 'season'],
ARRAY['It''s autumn.', 'It''s cool.', 'The leaves are yellow.']);

-- Unit 4 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U4'), 1, 'SU-G2U4-L1', '秋天的特征', 'Autumn Features', 'VOCABULARY',
'学习秋天特征相关词汇',
ARRAY['认读秋天词汇', '听懂秋天词汇', '能描述秋天'],
ARRAY['autumn', 'cool', 'leaf', 'leaves'],
ARRAY['It''s autumn.', 'It''s cool.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U4'), 2, 'SU-G2U4-L2', '秋天的颜色', 'Autumn Colours', 'VOCABULARY',
'学习秋天的颜色',
ARRAY['认读颜色词汇', '学会描述颜色', '能描述秋天'],
ARRAY['yellow', 'orange', 'red', 'brown'],
ARRAY['The leaves are yellow.', 'They are orange.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U4'), 3, 'SU-G2U4-L3', '描述秋天', 'Describing Autumn', 'SPEAKING',
'学习描述秋天',
ARRAY['学会描述秋天', '学会表达感受', '能进行简单对话'],
ARRAY['fall', 'season', 'like', 'love'],
ARRAY['I like autumn.', 'It''s a beautiful season.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L1'), 1, 'SU-G2U4-L1-G1', '词汇配对', 'WORD_MATCH', '将词汇与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L1'), 2, 'SU-G2U4-L1-G2', '听音选词', 'LISTENING', '听单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L1'), 3, 'SU-G2U4-L1-G3', '单词拼写', 'SPELLING', '拼写单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L1'), 4, 'SU-G2U4-L1-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L2'), 1, 'SU-G2U4-L2-G1', '颜色配对', 'WORD_MATCH', '将颜色与树叶配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L2'), 2, 'SU-G2U4-L2-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L2'), 3, 'SU-G2U4-L2-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L2'), 4, 'SU-G2U4-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L3'), 1, 'SU-G2U4-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L3'), 2, 'SU-G2U4-L3-G2', '口语练习', 'SPEAKING', '跟读描述句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L3'), 3, 'SU-G2U4-L3-G3', '对话练习', 'DIALOGUE', '模拟对话描述秋天', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U4-L3'), 4, 'SU-G2U4-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- Unit 5: Have some juice, please
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 5, 'SU-G2U5', '请喝点果汁', 'Have Some Juice, Please', 2, '上册', 
'学习食物和饮料相关词汇和句型',
ARRAY['认识食物和饮料', '学会表达需求', '学会礼貌用语'],
ARRAY['juice', 'milk', 'water', 'tea', 'coffee', 'bread', 'cake', 'egg', 'please', 'thanks'],
ARRAY['Have some juice, please.', 'I''d like some milk.', 'Here you are.', 'Thanks.']);

-- Unit 5 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U5'), 1, 'SU-G2U5-L1', '饮料', 'Drinks', 'VOCABULARY',
'学习饮料的英文名称',
ARRAY['认读饮料单词', '听懂饮料名称', '能指认饮料'],
ARRAY['juice', 'milk', 'water', 'tea', 'coffee'],
ARRAY['What''s this?', 'It''s juice.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U5'), 2, 'SU-G2U5-L2', '食物', 'Food', 'VOCABULARY',
'学习食物的英文名称',
ARRAY['认读食物单词', '听懂食物名称', '能指认食物'],
ARRAY['bread', 'cake', 'egg', 'rice', 'noodles'],
ARRAY['I''d like some bread.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U5'), 3, 'SU-G2U5-L3', '礼貌用语', 'Polite Expressions', 'SPEAKING',
'学习礼貌用语',
ARRAY['学会表达需求', '学会礼貌用语', '能进行简单对话'],
ARRAY['please', 'thanks', 'thank you', 'here you are'],
ARRAY['Have some ..., please.', 'Here you are.', 'Thanks.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L1'), 1, 'SU-G2U5-L1-G1', '饮料配对', 'WORD_MATCH', '将饮料单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L1'), 2, 'SU-G2U5-L1-G2', '听音选饮料', 'LISTENING', '听饮料单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L1'), 3, 'SU-G2U5-L1-G3', '饮料拼写', 'SPELLING', '拼写饮料单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L1'), 4, 'SU-G2U5-L1-G4', '饮料分类', 'WORD_MATCH', '将饮料按类别分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L2'), 1, 'SU-G2U5-L2-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L2'), 2, 'SU-G2U5-L2-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L2'), 3, 'SU-G2U5-L2-G3', '食物拼写', 'SPELLING', '拼写食物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L2'), 4, 'SU-G2U5-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L3'), 1, 'SU-G2U5-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L3'), 2, 'SU-G2U5-L3-G2', '对话练习', 'DIALOGUE', '模拟对话表达需求', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L3'), 3, 'SU-G2U5-L3-G3', '口语练习', 'SPEAKING', '跟读礼貌用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U5-L3'), 4, 'SU-G2U5-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- Unit 6: We like our school
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 6, 'SU-G2U6', '我们喜欢我们的学校', 'We Like Our School', 2, '上册', 
'学习学校相关词汇和句型',
ARRAY['认识学校场所', '学会描述学校', '学会表达喜好'],
ARRAY['school', 'classroom', 'playground', 'library', 'teacher', 'student', 'like', 'love', 'our'],
ARRAY['This is our school.', 'We like our school.', 'It''s big and beautiful.']);

-- Unit 6 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U6'), 1, 'SU-G2U6-L1', '学校场所', 'School Places', 'VOCABULARY',
'学习学校场所的英文名称',
ARRAY['认读学校场所单词', '听懂场所名称', '能指认场所'],
ARRAY['school', 'classroom', 'playground', 'library'],
ARRAY['This is our school.', 'It''s big.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U6'), 2, 'SU-G2U6-L2', '学校人物', 'School People', 'VOCABULARY',
'学习学校人物的英文名称',
ARRAY['认读人物单词', '听懂人物名称', '能指认人物'],
ARRAY['teacher', 'student', 'friend', 'classmate'],
ARRAY['She''s my teacher.', 'He''s my friend.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G2U6'), 3, 'SU-G2U6-L3', '描述学校', 'Describing School', 'SPEAKING',
'学习描述学校',
ARRAY['学会描述学校', '学会表达喜好', '能进行简单对话'],
ARRAY['like', 'love', 'our', 'beautiful'],
ARRAY['We like our school.', 'It''s beautiful.', 'I love my school.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L1'), 1, 'SU-G2U6-L1-G1', '场所配对', 'WORD_MATCH', '将场所单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L1'), 2, 'SU-G2U6-L1-G2', '听音选场所', 'LISTENING', '听场所单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L1'), 3, 'SU-G2U6-L1-G3', '场所拼写', 'SPELLING', '拼写场所单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L1'), 4, 'SU-G2U6-L1-G4', '场所功能', 'WORD_MATCH', '将场所与功能配对', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L2'), 1, 'SU-G2U6-L2-G1', '人物配对', 'WORD_MATCH', '将人物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L2'), 2, 'SU-G2U6-L2-G2', '听音选人物', 'LISTENING', '听人物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L2'), 3, 'SU-G2U6-L2-G3', '人物拼写', 'SPELLING', '拼写人物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L2'), 4, 'SU-G2U6-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L3'), 1, 'SU-G2U6-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L3'), 2, 'SU-G2U6-L3-G2', '口语练习', 'SPEAKING', '跟读描述句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L3'), 3, 'SU-G2U6-L3-G3', '对话练习', 'DIALOGUE', '模拟对话描述学校', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G2U6-L3'), 4, 'SU-G2U6-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);
