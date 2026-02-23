-- =============================================
-- 苏教译林版三年级上册课程内容
-- =============================================

-- Unit 1: Hello!
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 1, 'SU-G3U1', '你好！', 'Hello!', 3, '上册', 
'学习打招呼和自我介绍相关词汇和句型',
ARRAY['学会打招呼', '学会自我介绍', '学会询问姓名'],
ARRAY['hello', 'hi', 'good', 'morning', 'Miss', 'Mr', 'I', 'am', 'I''m', 'name', 'what', 'is', 'your', 'my'],
ARRAY['Hello, Miss Li.', 'Good morning.', 'I''m Mike.', 'What''s your name?', 'My name is Liu Tao.']);

-- Unit 1 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U1'), 1, 'SU-G3U1-L1', '打招呼', 'Greetings', 'SPEAKING',
'学习打招呼用语',
ARRAY['学会打招呼', '学会回应打招呼', '能主动打招呼'],
ARRAY['hello', 'hi', 'good', 'morning', 'Miss', 'Mr'],
ARRAY['Hello!', 'Good morning, Miss Li.', 'Hi, Mr Green.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U1'), 2, 'SU-G3U1-L2', '自我介绍', 'Self-introduction', 'SPEAKING',
'学习自我介绍',
ARRAY['学会自我介绍', '学会介绍他人', '能主动介绍'],
ARRAY['I', 'am', 'I''m', 'name', 'my'],
ARRAY['I''m Mike.', 'My name is Liu Tao.', 'Hello, I''m Yang Ling.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U1'), 3, 'SU-G3U1-L3', '询问姓名', 'Asking Names', 'SPEAKING',
'学习询问和回答姓名',
ARRAY['学会询问姓名', '学会回答姓名', '能进行简单对话'],
ARRAY['what', 'is', 'your', 'what''s'],
ARRAY['What''s your name?', 'My name is ...', 'I''m ...'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L1'), 1, 'SU-G3U1-L1-G1', '打招呼配对', 'WORD_MATCH', '将打招呼用语与场景配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L1'), 2, 'SU-G3U1-L1-G2', '听音选问候', 'LISTENING', '听问候语，选择正确的回应', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L1'), 3, 'SU-G3U1-L1-G3', '口语练习', 'SPEAKING', '跟读打招呼用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L1'), 4, 'SU-G3U1-L1-G4', '情景对话', 'DIALOGUE', '模拟真实情景打招呼', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L2'), 1, 'SU-G3U1-L2-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L2'), 2, 'SU-G3U1-L2-G2', '口语练习', 'SPEAKING', '跟读自我介绍句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L2'), 3, 'SU-G3U1-L2-G3', '角色扮演', 'DIALOGUE', '扮演不同角色自我介绍', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L2'), 4, 'SU-G3U1-L2-G4', '综合练习', 'WORD_MATCH', '综合运用本课所学知识', 2, 200, 100, 70, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L3'), 1, 'SU-G3U1-L3-G1', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L3'), 2, 'SU-G3U1-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答姓名', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L3'), 3, 'SU-G3U1-L3-G3', '听音回答', 'LISTENING', '听问题，选择正确的回答', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U1-L3'), 4, 'SU-G3U1-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 2: I'm Liu Tao
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 2, 'SU-G3U2', '我是刘涛', 'I''m Liu Tao', 3, '上册', 
'学习自我介绍和确认身份相关词汇和句型',
ARRAY['学会自我介绍', '学会确认身份', '学会使用yes/no'],
ARRAY['yes', 'no', 'not', 'you', 'are', 'you''re', 'I''m', 'he', 'she', 'he''s', 'she''s'],
ARRAY['Yes, I am.', 'No, I''m not.', 'Are you Liu Tao?', 'Yes, I am. / No, I''m not.']);

-- Unit 2 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U2'), 1, 'SU-G3U2-L1', '确认身份', 'Confirming Identity', 'SPEAKING',
'学习确认身份的句型',
ARRAY['学会询问身份', '学会确认身份', '能进行简单对话'],
ARRAY['yes', 'no', 'you', 'are', 'you''re'],
ARRAY['Are you ...?', 'Yes, I am.', 'No, I''m not.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U2'), 2, 'SU-G3U2-L2', '介绍他人', 'Introducing Others', 'SPEAKING',
'学习介绍他人',
ARRAY['学会使用he/she', '学会介绍他人', '能正确使用代词'],
ARRAY['he', 'she', 'he''s', 'she''s', 'this'],
ARRAY['He''s Mike.', 'She''s Yang Ling.', 'This is Liu Tao.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U2'), 3, 'SU-G3U2-L3', '综合练习', 'Comprehensive Practice', 'SPEAKING',
'综合运用本单元所学知识',
ARRAY['学会自我介绍', '学会介绍他人', '能进行完整对话'],
ARRAY['I''m', 'he''s', 'she''s', 'you''re'],
ARRAY['I''m Liu Tao.', 'He''s my friend.', 'She''s Yang Ling.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L1'), 1, 'SU-G3U2-L1-G1', '问答练习', 'GRAMMAR', '选择正确的回答', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L1'), 2, 'SU-G3U2-L1-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L1'), 3, 'SU-G3U2-L1-G3', '对话练习', 'DIALOGUE', '模拟对话确认身份', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L1'), 4, 'SU-G3U2-L1-G4', '听音回答', 'LISTENING', '听问题，选择正确的回答', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L2'), 1, 'SU-G3U2-L2-G1', '代词配对', 'WORD_MATCH', '将代词与人物配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L2'), 2, 'SU-G3U2-L2-G2', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L2'), 3, 'SU-G3U2-L2-G3', '口语练习', 'SPEAKING', '跟读介绍句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L2'), 4, 'SU-G3U2-L2-G4', '角色扮演', 'DIALOGUE', '扮演不同角色介绍他人', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L3'), 1, 'SU-G3U2-L3-G1', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L3'), 2, 'SU-G3U2-L3-G2', '对话练习', 'DIALOGUE', '模拟对话介绍人物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L3'), 3, 'SU-G3U2-L3-G3', '口语练习', 'SPEAKING', '跟读介绍句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U2-L3'), 4, 'SU-G3U2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 3: My friends
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 3, 'SU-G3U3', '我的朋友', 'My Friends', 3, '上册', 
'学习朋友相关词汇和句型',
ARRAY['学会描述朋友', '学会介绍朋友', '学会表达友谊'],
ARRAY['friend', 'friends', 'she', 'he', 'is', 'tall', 'short', 'thin', 'fat', 'beautiful', 'handsome'],
ARRAY['She''s my friend.', 'He''s tall.', 'She''s beautiful.', 'We are friends.']);

-- Unit 3 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U3'), 1, 'SU-G3U3-L1', '描述外貌', 'Describing Appearance', 'VOCABULARY',
'学习描述外貌的词汇',
ARRAY['认读外貌词汇', '听懂外貌词汇', '能描述外貌'],
ARRAY['tall', 'short', 'thin', 'fat'],
ARRAY['He''s tall.', 'She''s short.', 'He''s thin.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U3'), 2, 'SU-G3U3-L2', '描述特征', 'Describing Features', 'VOCABULARY',
'学习描述特征的词汇',
ARRAY['认读特征词汇', '听懂特征词汇', '能描述特征'],
ARRAY['beautiful', 'handsome', 'cute', 'nice'],
ARRAY['She''s beautiful.', 'He''s handsome.', 'She''s cute.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U3'), 3, 'SU-G3U3-L3', '介绍朋友', 'Introducing Friends', 'SPEAKING',
'学习介绍朋友',
ARRAY['学会介绍朋友', '学会描述朋友', '能进行简单对话'],
ARRAY['friend', 'friends', 'my', 'your', 'his', 'her'],
ARRAY['She''s my friend.', 'He''s my friend.', 'We are friends.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L1'), 1, 'SU-G3U3-L1-G1', '形容词配对', 'WORD_MATCH', '将形容词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L1'), 2, 'SU-G3U3-L1-G2', '听音选形容词', 'LISTENING', '听形容词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L1'), 3, 'SU-G3U3-L1-G3', '形容词拼写', 'SPELLING', '拼写形容词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L1'), 4, 'SU-G3U3-L1-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L2'), 1, 'SU-G3U3-L2-G1', '形容词配对', 'WORD_MATCH', '将形容词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L2'), 2, 'SU-G3U3-L2-G2', '听音选形容词', 'LISTENING', '听形容词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L2'), 3, 'SU-G3U3-L2-G3', '形容词拼写', 'SPELLING', '拼写形容词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L2'), 4, 'SU-G3U3-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L3'), 1, 'SU-G3U3-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L3'), 2, 'SU-G3U3-L3-G2', '口语练习', 'SPEAKING', '跟读介绍句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L3'), 3, 'SU-G3U3-L3-G3', '对话练习', 'DIALOGUE', '模拟对话介绍朋友', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U3-L3'), 4, 'SU-G3U3-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 4: My family
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 4, 'SU-G3U4', '我的家庭', 'My Family', 3, '上册', 
'学习家庭成员相关词汇和句型',
ARRAY['认识家庭成员', '学会介绍家人', '学会描述家人'],
ARRAY['father', 'mother', 'brother', 'sister', 'grandfather', 'grandmother', 'family', 'me', 'this'],
ARRAY['This is my father.', 'He''s my brother.', 'This is me.', 'I love my family.']);

-- Unit 4 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U4'), 1, 'SU-G3U4-L1', '核心家庭成员', 'Core Family Members', 'VOCABULARY',
'学习核心家庭成员的英文名称',
ARRAY['认读家庭成员单词', '听懂家庭成员名称', '能指认家庭成员'],
ARRAY['father', 'mother', 'brother', 'sister'],
ARRAY['This is my father.', 'She''s my mother.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U4'), 2, 'SU-G3U4-L2', '扩展家庭成员', 'Extended Family Members', 'VOCABULARY',
'学习扩展家庭成员的英文名称',
ARRAY['认读扩展家庭成员单词', '区分不同家庭成员', '能介绍家庭成员'],
ARRAY['grandfather', 'grandmother', 'family', 'me'],
ARRAY['This is my grandfather.', 'She''s my grandmother.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U4'), 3, 'SU-G3U4-L3', '介绍家庭', 'Introducing Family', 'SPEAKING',
'学习介绍自己的家庭',
ARRAY['学会介绍家庭', '学会描述家人', '能进行简单对话'],
ARRAY['this', 'is', 'love', 'my'],
ARRAY['This is my family.', 'This is me.', 'I love my family.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L1'), 1, 'SU-G3U4-L1-G1', '家庭成员配对', 'WORD_MATCH', '将家庭成员单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L1'), 2, 'SU-G3U4-L1-G2', '听音选成员', 'LISTENING', '听家庭成员单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L1'), 3, 'SU-G3U4-L1-G3', '单词拼写', 'SPELLING', '拼写家庭成员单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L1'), 4, 'SU-G3U4-L1-G4', '家庭树', 'WORD_MATCH', '根据家庭树选择正确的成员', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L2'), 1, 'SU-G3U4-L2-G1', '家庭成员配对', 'WORD_MATCH', '将家庭成员单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L2'), 2, 'SU-G3U4-L2-G2', '听音选成员', 'LISTENING', '听家庭成员单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L2'), 3, 'SU-G3U4-L2-G3', '单词拼写', 'SPELLING', '拼写家庭成员单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L2'), 4, 'SU-G3U4-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L3'), 1, 'SU-G3U4-L3-G1', '口语练习', 'SPEAKING', '跟读介绍家庭句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L3'), 2, 'SU-G3U4-L3-G2', '对话练习', 'DIALOGUE', '模拟对话介绍家庭', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L3'), 3, 'SU-G3U4-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U4-L3'), 4, 'SU-G3U4-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 5: Look at me!
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 5, 'SU-G3U5', '看我！', 'Look at Me!', 3, '上册', 
'学习服装相关词汇和句型',
ARRAY['认识服装', '学会描述服装', '学会表达喜好'],
ARRAY['T-shirt', 'skirt', 'cap', 'jacket', 'dress', 'look', 'at', 'nice', 'great', 'cool'],
ARRAY['Look at my T-shirt.', 'It''s nice.', 'Look at me!', 'Great!']);

-- Unit 5 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U5'), 1, 'SU-G3U5-L1', '认识服装', 'Clothes', 'VOCABULARY',
'学习常见服装的英文名称',
ARRAY['认读服装单词', '听懂服装名称', '能指认服装'],
ARRAY['T-shirt', 'skirt', 'cap', 'jacket', 'dress'],
ARRAY['Look at my T-shirt.', 'It''s nice.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U5'), 2, 'SU-G3U5-L2', '描述服装', 'Describing Clothes', 'VOCABULARY',
'学习描述服装的词汇',
ARRAY['认读描述词汇', '学会描述服装', '能表达感受'],
ARRAY['nice', 'great', 'cool', 'beautiful', 'new'],
ARRAY['It''s nice!', 'It''s great!', 'It''s cool!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U5'), 3, 'SU-G3U5-L3', '展示服装', 'Showing Clothes', 'SPEAKING',
'学习展示和描述服装',
ARRAY['学会展示服装', '学会描述服装', '能进行简单对话'],
ARRAY['look', 'at', 'my', 'your'],
ARRAY['Look at my ...', 'It''s ...', 'Look at me!'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L1'), 1, 'SU-G3U5-L1-G1', '服装配对', 'WORD_MATCH', '将服装单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L1'), 2, 'SU-G3U5-L1-G2', '听音选服装', 'LISTENING', '听服装单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L1'), 3, 'SU-G3U5-L1-G3', '服装拼写', 'SPELLING', '拼写服装单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L1'), 4, 'SU-G3U5-L1-G4', '服装分类', 'WORD_MATCH', '将服装按类别分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L2'), 1, 'SU-G3U5-L2-G1', '形容词配对', 'WORD_MATCH', '将形容词与服装配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L2'), 2, 'SU-G3U5-L2-G2', '听音选形容词', 'LISTENING', '听形容词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L2'), 3, 'SU-G3U5-L2-G3', '形容词拼写', 'SPELLING', '拼写形容词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L2'), 4, 'SU-G3U5-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L3'), 1, 'SU-G3U5-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L3'), 2, 'SU-G3U5-L3-G2', '口语练习', 'SPEAKING', '跟读展示句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L3'), 3, 'SU-G3U5-L3-G3', '对话练习', 'DIALOGUE', '模拟对话展示和描述服装', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U5-L3'), 4, 'SU-G3U5-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 6: Colours
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 6, 'SU-G3U6', '颜色', 'Colours', 3, '上册', 
'学习颜色相关词汇和句型',
ARRAY['认识颜色', '学会描述颜色', '学会询问颜色'],
ARRAY['red', 'blue', 'yellow', 'green', 'orange', 'black', 'white', 'brown', 'colour', 'color', 'now'],
ARRAY['What colour is it?', 'It''s red.', 'Colour it blue.', 'Look, it''s red and yellow.']);

-- Unit 6 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U6'), 1, 'SU-G3U6-L1', '认识颜色', 'Colours', 'VOCABULARY',
'学习常见颜色的英文名称',
ARRAY['认读颜色单词', '听懂颜色名称', '能指认颜色'],
ARRAY['red', 'blue', 'yellow', 'green', 'orange'],
ARRAY['What colour is it?', 'It''s red.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U6'), 2, 'SU-G3U6-L2', '更多颜色', 'More Colours', 'VOCABULARY',
'学习更多颜色的英文名称',
ARRAY['认读更多颜色单词', '区分不同颜色', '能描述物品颜色'],
ARRAY['black', 'white', 'brown', 'purple', 'pink'],
ARRAY['Colour it blue.', 'Look, it''s red and yellow.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U6'), 3, 'SU-G3U6-L3', '颜色对话', 'Colour Dialogues', 'SPEAKING',
'学习询问和描述颜色',
ARRAY['学会询问颜色', '学会描述颜色', '能进行简单对话'],
ARRAY['colour', 'color', 'what', 'is', 'it'],
ARRAY['What colour is it?', 'It''s ...', 'Colour it ...'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L1'), 1, 'SU-G3U6-L1-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与颜色配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L1'), 2, 'SU-G3U6-L1-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的颜色', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L1'), 3, 'SU-G3U6-L1-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L1'), 4, 'SU-G3U6-L1-G4', '颜色涂色', 'WORD_MATCH', '根据单词给图片涂色', 2, 200, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L2'), 1, 'SU-G3U6-L2-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与颜色配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L2'), 2, 'SU-G3U6-L2-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的颜色', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L2'), 3, 'SU-G3U6-L2-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L2'), 4, 'SU-G3U6-L2-G4', '颜色分类', 'WORD_MATCH', '将物品按颜色分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L3'), 1, 'SU-G3U6-L3-G1', '对话练习', 'DIALOGUE', '模拟对话询问和回答颜色', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L3'), 2, 'SU-G3U6-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L3'), 3, 'SU-G3U6-L3-G3', '看图说话', 'SPEAKING', '根据图片描述颜色', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U6-L3'), 4, 'SU-G3U6-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 7: Would you like a pie?
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 7, 'SU-G3U7', '你想吃派吗？', 'Would You Like a Pie?', 3, '上册', 
'学习食物和礼貌用语相关词汇和句型',
ARRAY['认识食物', '学会表达需求', '学会礼貌用语'],
ARRAY['pie', 'ice cream', 'egg', 'cake', 'sweet', 'would', 'like', 'yes', 'please', 'no', 'thank'],
ARRAY['Would you like a pie?', 'Yes, please.', 'No, thank you.', 'What about a cake?']);

-- Unit 7 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U7'), 1, 'SU-G3U7-L1', '认识食物', 'Food', 'VOCABULARY',
'学习常见食物的英文名称',
ARRAY['认读食物单词', '听懂食物名称', '能指认食物'],
ARRAY['pie', 'ice cream', 'egg', 'cake'],
ARRAY['Would you like a pie?', 'What about a cake?'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U7'), 2, 'SU-G3U7-L2', '描述食物', 'Describing Food', 'VOCABULARY',
'学习描述食物的词汇',
ARRAY['认读描述词汇', '学会描述食物', '能表达感受'],
ARRAY['sweet', 'yummy', 'nice', 'good'],
ARRAY['It''s sweet.', 'It''s yummy.', 'It''s nice.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U7'), 3, 'SU-G3U7-L3', '礼貌用语', 'Polite Expressions', 'SPEAKING',
'学习礼貌用语',
ARRAY['学会表达需求', '学会礼貌用语', '能进行简单对话'],
ARRAY['would', 'like', 'yes', 'please', 'no', 'thank'],
ARRAY['Would you like ...?', 'Yes, please.', 'No, thank you.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L1'), 1, 'SU-G3U7-L1-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L1'), 2, 'SU-G3U7-L1-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L1'), 3, 'SU-G3U7-L1-G3', '食物拼写', 'SPELLING', '拼写食物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L1'), 4, 'SU-G3U7-L1-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L2'), 1, 'SU-G3U7-L2-G1', '形容词配对', 'WORD_MATCH', '将形容词与食物配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L2'), 2, 'SU-G3U7-L2-G2', '听音选形容词', 'LISTENING', '听形容词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L2'), 3, 'SU-G3U7-L2-G3', '形容词拼写', 'SPELLING', '拼写形容词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L2'), 4, 'SU-G3U7-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L3'), 1, 'SU-G3U7-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L3'), 2, 'SU-G3U7-L3-G2', '对话练习', 'DIALOGUE', '模拟对话表达需求', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L3'), 3, 'SU-G3U7-L3-G3', '口语练习', 'SPEAKING', '跟读礼貌用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U7-L3'), 4, 'SU-G3U7-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 8: Happy New Year!
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 8, 'SU-G3U8', '新年快乐！', 'Happy New Year!', 3, '上册', 
'学习节日和祝福相关词汇和句型',
ARRAY['认识节日', '学会表达祝福', '学会赠送礼物'],
ARRAY['new', 'year', 'happy', 'birthday', 'uncle', 'aunt', 'this', 'for', 'you', 'thank'],
ARRAY['Happy New Year!', 'Happy birthday!', 'This is for you.', 'Thank you.']);

-- Unit 8 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U8'), 1, 'SU-G3U8-L1', '节日祝福', 'Holiday Wishes', 'SPEAKING',
'学习表达节日祝福',
ARRAY['学会表达祝福', '学会回应祝福', '能进行简单对话'],
ARRAY['new', 'year', 'happy', 'birthday'],
ARRAY['Happy New Year!', 'Happy birthday!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U8'), 2, 'SU-G3U8-L2', '赠送礼物', 'Giving Gifts', 'SPEAKING',
'学习赠送礼物的句型',
ARRAY['学会赠送礼物', '学会接受礼物', '能进行简单对话'],
ARRAY['this', 'for', 'you', 'thank'],
ARRAY['This is for you.', 'Thank you.', 'What''s this?'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G3U8'), 3, 'SU-G3U8-L3', '综合练习', 'Comprehensive Practice', 'SPEAKING',
'综合运用本单元所学知识',
ARRAY['学会表达祝福', '学会赠送礼物', '能进行完整对话'],
ARRAY['uncle', 'aunt', 'happy', 'thank'],
ARRAY['Happy New Year, Uncle!', 'This is for you, Aunt.', 'Thank you.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L1'), 1, 'SU-G3U8-L1-G1', '祝福语配对', 'WORD_MATCH', '将祝福语与节日配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L1'), 2, 'SU-G3U8-L1-G2', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L1'), 3, 'SU-G3U8-L1-G3', '口语练习', 'SPEAKING', '跟读祝福用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L1'), 4, 'SU-G3U8-L1-G4', '对话练习', 'DIALOGUE', '模拟对话表达和回应祝福', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L2'), 1, 'SU-G3U8-L2-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L2'), 2, 'SU-G3U8-L2-G2', '对话练习', 'DIALOGUE', '模拟对话赠送礼物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L2'), 3, 'SU-G3U8-L2-G3', '口语练习', 'SPEAKING', '跟读赠送礼物句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L2'), 4, 'SU-G3U8-L2-G4', '情景对话', 'DIALOGUE', '模拟真实情景赠送礼物', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L3'), 1, 'SU-G3U8-L3-G1', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L3'), 2, 'SU-G3U8-L3-G2', '对话练习', 'DIALOGUE', '模拟对话表达祝福和赠送礼物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L3'), 3, 'SU-G3U8-L3-G3', '口语练习', 'SPEAKING', '跟读祝福和感谢用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G3U8-L3'), 4, 'SU-G3U8-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);
