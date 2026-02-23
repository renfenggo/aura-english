-- =============================================
-- 苏教译林版一年级上册课程内容
-- =============================================

-- Unit 1: I'm Liu Tao
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 1, 'SU-G1U1', '我是刘涛', 'I''m Liu Tao', 1, '上册', 
'学习自我介绍相关词汇和句型',
ARRAY['学会自我介绍', '学会询问姓名', '学会打招呼'],
ARRAY['I', 'am', 'I''m', 'hello', 'hi', 'name', 'Liu Tao', 'Yang Ling'],
ARRAY['Hello, I''m Liu Tao.', 'Hi, I''m Yang Ling.', 'What''s your name?']);

-- Unit 1 Lesson 1
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U1'), 1, 'SU-G1U1-L1', '打招呼', 'Greetings', 'SPEAKING',
'学习打招呼用语',
ARRAY['学会打招呼', '学会回应打招呼', '能主动打招呼'],
ARRAY['hello', 'hi', 'good'],
ARRAY['Hello!', 'Hi!', 'Good morning!'],
40);

-- Lesson 1 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L1'), 1, 'SU-G1U1-L1-G1', '打招呼配对', 'WORD_MATCH', '将打招呼用语与场景配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L1'), 2, 'SU-G1U1-L1-G2', '听音选问候', 'LISTENING', '听问候语，选择正确的回应', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L1'), 3, 'SU-G1U1-L1-G3', '口语练习', 'SPEAKING', '跟读打招呼用语', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L1'), 4, 'SU-G1U1-L1-G4', '情景对话', 'DIALOGUE', '模拟真实情景打招呼', 1, 200, 100, 60, 7, 15, 8);

-- Unit 1 Lesson 2
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U1'), 2, 'SU-G1U1-L2', '自我介绍', 'Self-introduction', 'SPEAKING',
'学习自我介绍',
ARRAY['学会自我介绍', '学会介绍他人', '能主动介绍'],
ARRAY['I', 'am', 'I''m', 'my', 'name'],
ARRAY['I''m Liu Tao.', 'My name is Yang Ling.'],
40);

-- Lesson 2 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L2'), 1, 'SU-G1U1-L2-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L2'), 2, 'SU-G1U1-L2-G2', '口语练习', 'SPEAKING', '跟读自我介绍句型', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L2'), 3, 'SU-G1U1-L2-G3', '角色扮演', 'DIALOGUE', '扮演不同角色自我介绍', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L2'), 4, 'SU-G1U1-L2-G4', '综合练习', 'WORD_MATCH', '综合运用本课所学知识', 1, 200, 100, 70, 7, 15, 8);

-- Unit 1 Lesson 3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U1'), 3, 'SU-G1U1-L3', '询问姓名', 'Asking Names', 'SPEAKING',
'学习询问和回答姓名',
ARRAY['学会询问姓名', '学会回答姓名', '能进行简单对话'],
ARRAY['what', 'your', 'is'],
ARRAY['What''s your name?', 'I''m ...', 'My name is ...'],
40);

-- Lesson 3 游戏 1-4
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L3'), 1, 'SU-G1U1-L3-G1', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L3'), 2, 'SU-G1U1-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答姓名', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L3'), 3, 'SU-G1U1-L3-G3', '听音回答', 'LISTENING', '听问题，选择正确的回答', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U1-L3'), 4, 'SU-G1U1-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 2: Good morning!
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 2, 'SU-G1U2', '早上好！', 'Good Morning!', 1, '上册', 
'学习不同时段的问候语',
ARRAY['学会不同时段问候', '学会回应问候', '能在合适时段使用问候语'],
ARRAY['good', 'morning', 'afternoon', 'evening', 'night', 'bye', 'goodbye'],
ARRAY['Good morning!', 'Good afternoon!', 'Good evening!', 'Goodbye!']);

-- Unit 2 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U2'), 1, 'SU-G1U2-L1', '早上和下午', 'Morning and Afternoon', 'VOCABULARY',
'学习早上和下午的问候语',
ARRAY['学会早上问候', '学会下午问候', '能区分使用'],
ARRAY['good', 'morning', 'afternoon'],
ARRAY['Good morning!', 'Good afternoon!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U2'), 2, 'SU-G1U2-L2', '晚上和告别', 'Evening and Goodbye', 'VOCABULARY',
'学习晚上问候和告别用语',
ARRAY['学会晚上问候', '学会告别', '能正确使用'],
ARRAY['evening', 'night', 'bye', 'goodbye'],
ARRAY['Good evening!', 'Good night!', 'Goodbye!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U2'), 3, 'SU-G1U2-L3', '问候对话', 'Greeting Dialogues', 'SPEAKING',
'学习在不同时段进行问候对话',
ARRAY['学会选择合适问候语', '学会回应问候', '能进行完整对话'],
ARRAY['how', 'are', 'you', 'fine', 'thank'],
ARRAY['How are you?', 'I''m fine, thank you.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L1'), 1, 'SU-G1U2-L1-G1', '时段配对', 'WORD_MATCH', '将问候语与时段配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L1'), 2, 'SU-G1U2-L1-G2', '听音选问候', 'LISTENING', '听问候语，选择正确的时段', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L1'), 3, 'SU-G1U2-L1-G3', '口语练习', 'SPEAKING', '跟读问候语', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L1'), 4, 'SU-G1U2-L1-G4', '情景选择', 'WORD_MATCH', '根据情景选择合适的问候语', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L2'), 1, 'SU-G1U2-L2-G1', '问候语配对', 'WORD_MATCH', '将问候语与场景配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L2'), 2, 'SU-G1U2-L2-G2', '听音选问候', 'LISTENING', '听问候语，选择正确的场景', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L2'), 3, 'SU-G1U2-L2-G3', '口语练习', 'SPEAKING', '跟读告别用语', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L2'), 4, 'SU-G1U2-L2-G4', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L3'), 1, 'SU-G1U2-L3-G1', '对话练习', 'DIALOGUE', '模拟问候对话', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L3'), 2, 'SU-G1U2-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L3'), 3, 'SU-G1U2-L3-G3', '听音回答', 'LISTENING', '听问题，选择正确的回答', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U2-L3'), 4, 'SU-G1U2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 3: This is Miss Li
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 3, 'SU-G1U3', '这是李老师', 'This is Miss Li', 1, '上册', 
'学习介绍他人相关词汇和句型',
ARRAY['学会介绍他人', '学会称呼老师', '学会介绍家人'],
ARRAY['this', 'is', 'Miss', 'Mr', 'Mrs', 'teacher', 'mum', 'dad'],
ARRAY['This is Miss Li.', 'This is my mum.', 'Nice to meet you.']);

-- Unit 3 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U3'), 1, 'SU-G1U3-L1', '介绍老师', 'Introducing Teachers', 'SPEAKING',
'学习介绍老师',
ARRAY['学会称呼老师', '学会介绍老师', '能正确使用称呼'],
ARRAY['this', 'is', 'Miss', 'Mr', 'Mrs', 'teacher'],
ARRAY['This is Miss Li.', 'This is Mr Wang.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U3'), 2, 'SU-G1U3-L2', '介绍家人', 'Introducing Family', 'SPEAKING',
'学习介绍家人',
ARRAY['学会称呼家人', '学会介绍家人', '能正确使用称呼'],
ARRAY['mum', 'dad', 'family', 'my'],
ARRAY['This is my mum.', 'This is my dad.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U3'), 3, 'SU-G1U3-L3', '见面问候', 'Meeting People', 'SPEAKING',
'学习见面时的问候语',
ARRAY['学会见面问候', '学会回应问候', '能进行完整对话'],
ARRAY['nice', 'meet', 'you', 'too'],
ARRAY['Nice to meet you.', 'Nice to meet you, too.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L1'), 1, 'SU-G1U3-L1-G1', '称呼配对', 'WORD_MATCH', '将称呼与人物配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L1'), 2, 'SU-G1U3-L1-G2', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L1'), 3, 'SU-G1U3-L1-G3', '口语练习', 'SPEAKING', '跟读介绍句型', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L1'), 4, 'SU-G1U3-L1-G4', '角色扮演', 'DIALOGUE', '扮演不同角色介绍老师', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L2'), 1, 'SU-G1U3-L2-G1', '家人配对', 'WORD_MATCH', '将称呼与家人配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L2'), 2, 'SU-G1U3-L2-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L2'), 3, 'SU-G1U3-L2-G3', '口语练习', 'SPEAKING', '跟读介绍家人句型', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L2'), 4, 'SU-G1U3-L2-G4', '情景对话', 'DIALOGUE', '模拟介绍家人的情景', 1, 200, 100, 60, 7, 15, 8),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L3'), 1, 'SU-G1U3-L3-G1', '问候语配对', 'WORD_MATCH', '将问候语与回应配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L3'), 2, 'SU-G1U3-L3-G2', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L3'), 3, 'SU-G1U3-L3-G3', '对话练习', 'DIALOGUE', '模拟见面问候对话', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U3-L3'), 4, 'SU-G1U3-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 4: Is this a teddy?
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 4, 'SU-G1U4', '这是泰迪熊吗？', 'Is This a Teddy?', 1, '上册', 
'学习询问物品名称相关词汇和句型',
ARRAY['学会询问物品', '学会回答物品', '学会使用疑问句'],
ARRAY['this', 'is', 'yes', 'no', 'teddy', 'bear', 'dog', 'cat', 'panda'],
ARRAY['Is this a ...?', 'Yes, it is.', 'No, it isn''t.']);

-- Unit 4 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U4'), 1, 'SU-G1U4-L1', '认识玩具', 'Toys', 'VOCABULARY',
'学习常见玩具的英文名称',
ARRAY['认读玩具单词', '听懂玩具名称', '能指认玩具'],
ARRAY['teddy', 'bear', 'dog', 'cat'],
ARRAY['What''s this?', 'It''s a teddy.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U4'), 2, 'SU-G1U4-L2', '更多玩具', 'More Toys', 'VOCABULARY',
'学习更多玩具的英文名称',
ARRAY['认读更多玩具单词', '区分不同玩具', '能描述玩具'],
ARRAY['panda', 'rabbit', 'monkey', 'toy'],
ARRAY['Is this a panda?', 'Yes, it is.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U4'), 3, 'SU-G1U4-L3', '询问物品', 'Asking About Objects', 'SPEAKING',
'学习询问和回答物品名称',
ARRAY['学会询问物品', '学会回答物品', '能进行简单对话'],
ARRAY['yes', 'no', 'it', 'isn''t'],
ARRAY['Is this a ...?', 'Yes, it is.', 'No, it isn''t.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L1'), 1, 'SU-G1U4-L1-G1', '玩具配对', 'WORD_MATCH', '将玩具单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L1'), 2, 'SU-G1U4-L1-G2', '听音选玩具', 'LISTENING', '听玩具单词，选择正确的玩具', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L1'), 3, 'SU-G1U4-L1-G3', '玩具拼写', 'SPELLING', '拼写玩具单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L1'), 4, 'SU-G1U4-L1-G4', '玩具消消乐', 'WORD_MATCH', '找到相同的玩具单词配对消除', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L2'), 1, 'SU-G1U4-L2-G1', '玩具配对', 'WORD_MATCH', '将玩具单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L2'), 2, 'SU-G1U4-L2-G2', '听音选玩具', 'LISTENING', '听玩具单词，选择正确的玩具', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L2'), 3, 'SU-G1U4-L2-G3', '玩具拼写', 'SPELLING', '拼写玩具单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L2'), 4, 'SU-G1U4-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L3'), 1, 'SU-G1U4-L3-G1', '问答练习', 'GRAMMAR', '选择正确的回答', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L3'), 2, 'SU-G1U4-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L3'), 3, 'SU-G1U4-L3-G3', '对话练习', 'DIALOGUE', '模拟对话询问和回答物品', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U4-L3'), 4, 'SU-G1U4-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 5: A cherry, please
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 5, 'SU-G1U5', '请给我一个樱桃', 'A Cherry, Please', 1, '上册', 
'学习请求物品相关词汇和句型',
ARRAY['学会请求物品', '学会礼貌用语', '学会表达感谢'],
ARRAY['please', 'thank', 'you', 'cherry', 'banana', 'apple', 'orange', 'pear'],
ARRAY['A ..., please.', 'Here you are.', 'Thank you.']);

-- Unit 5 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U5'), 1, 'SU-G1U5-L1', '认识水果', 'Fruit', 'VOCABULARY',
'学习常见水果的英文名称',
ARRAY['认读水果单词', '听懂水果名称', '能指认水果'],
ARRAY['cherry', 'banana', 'apple', 'orange'],
ARRAY['What''s this?', 'It''s a cherry.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U5'), 2, 'SU-G1U5-L2', '更多水果', 'More Fruit', 'VOCABULARY',
'学习更多水果的英文名称',
ARRAY['认读更多水果单词', '区分不同水果', '能描述水果'],
ARRAY['pear', 'grape', 'watermelon', 'fruit'],
ARRAY['I like pears.', 'They are sweet.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U5'), 3, 'SU-G1U5-L3', '请求物品', 'Asking for Things', 'SPEAKING',
'学习请求物品的句型',
ARRAY['学会请求物品', '学会礼貌用语', '能进行简单对话'],
ARRAY['please', 'thank', 'you', 'here'],
ARRAY['A ..., please.', 'Here you are.', 'Thank you.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L1'), 1, 'SU-G1U5-L1-G1', '水果配对', 'WORD_MATCH', '将水果单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L1'), 2, 'SU-G1U5-L1-G2', '听音选水果', 'LISTENING', '听水果单词，选择正确的水果', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L1'), 3, 'SU-G1U5-L1-G3', '水果拼写', 'SPELLING', '拼写水果单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L1'), 4, 'SU-G1U5-L1-G4', '水果分类', 'WORD_MATCH', '将水果按颜色分类', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L2'), 1, 'SU-G1U5-L2-G1', '水果配对', 'WORD_MATCH', '将水果单词与图片配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L2'), 2, 'SU-G1U5-L2-G2', '听音选水果', 'LISTENING', '听水果单词，选择正确的水果', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L2'), 3, 'SU-G1U5-L2-G3', '水果拼写', 'SPELLING', '拼写水果单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L2'), 4, 'SU-G1U5-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L3'), 1, 'SU-G1U5-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L3'), 2, 'SU-G1U5-L3-G2', '对话练习', 'DIALOGUE', '模拟对话请求物品', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L3'), 3, 'SU-G1U5-L3-G3', '口语练习', 'SPEAKING', '跟读礼貌用语', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U5-L3'), 4, 'SU-G1U5-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);

-- =============================================
-- Unit 6: Look at my balloon
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'SU'), 6, 'SU-G1U6', '看我的气球', 'Look at My Balloon', 1, '上册', 
'学习展示物品相关词汇和句型',
ARRAY['学会展示物品', '学会描述物品', '学会表达赞美'],
ARRAY['look', 'at', 'my', 'balloon', 'red', 'blue', 'yellow', 'green', 'nice', 'great'],
ARRAY['Look at my balloon.', 'It''s nice.', 'It''s great.']);

-- Unit 6 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U6'), 1, 'SU-G1U6-L1', '认识气球', 'Balloons', 'VOCABULARY',
'学习气球相关词汇',
ARRAY['认读气球单词', '听懂气球名称', '能指认气球'],
ARRAY['balloon', 'red', 'blue', 'yellow'],
ARRAY['Look at my balloon.', 'It''s red.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U6'), 2, 'SU-G1U6-L2', '更多颜色', 'More Colours', 'VOCABULARY',
'学习更多颜色词汇',
ARRAY['认读更多颜色单词', '区分不同颜色', '能描述物品颜色'],
ARRAY['green', 'orange', 'purple', 'pink'],
ARRAY['Look at my balloon.', 'It''s green.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'SU-G1U6'), 3, 'SU-G1U6-L3', '表达赞美', 'Expressing Praise', 'SPEAKING',
'学习表达赞美',
ARRAY['学会表达赞美', '学会回应赞美', '能进行简单对话'],
ARRAY['nice', 'great', 'beautiful', 'cool'],
ARRAY['It''s nice!', 'It''s great!', 'How beautiful!'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L1'), 1, 'SU-G1U6-L1-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与气球配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L1'), 2, 'SU-G1U6-L1-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的气球', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L1'), 3, 'SU-G1U6-L1-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L1'), 4, 'SU-G1U6-L1-G4', '口语练习', 'SPEAKING', '跟读展示句型', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L2'), 1, 'SU-G1U6-L2-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与气球配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L2'), 2, 'SU-G1U6-L2-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的气球', 1, 90, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L2'), 3, 'SU-G1U6-L2-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L2'), 4, 'SU-G1U6-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 1, 150, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L3'), 1, 'SU-G1U6-L3-G1', '赞美语配对', 'WORD_MATCH', '将赞美语与场景配对', 1, 120, 100, 60, 5, 10, 5),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L3'), 2, 'SU-G1U6-L3-G2', '对话练习', 'DIALOGUE', '模拟对话展示和赞美', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L3'), 3, 'SU-G1U6-L3-G3', '口语练习', 'SPEAKING', '跟读赞美用语', 1, 180, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'SU-G1U6-L3'), 4, 'SU-G1U6-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 1, 200, 100, 70, 7, 15, 8);
