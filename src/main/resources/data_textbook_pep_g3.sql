-- =============================================
-- 人教版PEP三年级上册课程内容
-- =============================================

-- Unit 1: Hello!
INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 1, 'PEP-G3U1', '你好！', 'Hello!', 3, '上册', 
'学习打招呼和自我介绍相关词汇和句型',
ARRAY['学会打招呼', '学会自我介绍', '学会询问姓名'],
ARRAY['hello', 'hi', 'I', 'am', 'I''m', 'name', 'what', 'is', 'your', 'my', 'goodbye', 'bye'],
ARRAY['Hello, I''m Mike.', 'What''s your name?', 'My name is John.', 'Goodbye!']);

-- Unit 1 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U1'), 1, 'PEP-G3U1-L1', '打招呼', 'Greetings', 'SPEAKING',
'学习打招呼用语',
ARRAY['学会打招呼', '学会回应打招呼', '能主动打招呼'],
ARRAY['hello', 'hi', 'goodbye', 'bye'],
ARRAY['Hello!', 'Hi!', 'Goodbye!', 'Bye!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U1'), 2, 'PEP-G3U1-L2', '自我介绍', 'Self-introduction', 'SPEAKING',
'学习自我介绍',
ARRAY['学会自我介绍', '学会介绍他人', '能主动介绍'],
ARRAY['I', 'am', 'I''m', 'name', 'my'],
ARRAY['I''m Mike.', 'My name is John.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U1'), 3, 'PEP-G3U1-L3', '询问姓名', 'Asking Names', 'SPEAKING',
'学习询问和回答姓名',
ARRAY['学会询问姓名', '学会回答姓名', '能进行简单对话'],
ARRAY['what', 'is', 'your', 'what''s'],
ARRAY['What''s your name?', 'My name is ...', 'I''m ...'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L1'), 1, 'PEP-G3U1-L1-G1', '打招呼配对', 'WORD_MATCH', '将打招呼用语与场景配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L1'), 2, 'PEP-G3U1-L1-G2', '听音选问候', 'LISTENING', '听问候语，选择正确的回应', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L1'), 3, 'PEP-G3U1-L1-G3', '口语练习', 'SPEAKING', '跟读打招呼用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L1'), 4, 'PEP-G3U1-L1-G4', '情景对话', 'DIALOGUE', '模拟真实情景打招呼', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L2'), 1, 'PEP-G3U1-L2-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L2'), 2, 'PEP-G3U1-L2-G2', '口语练习', 'SPEAKING', '跟读自我介绍句型', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L2'), 3, 'PEP-G3U1-L2-G3', '角色扮演', 'DIALOGUE', '扮演不同角色自我介绍', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L2'), 4, 'PEP-G3U1-L2-G4', '综合练习', 'WORD_MATCH', '综合运用本课所学知识', 2, 200, 100, 70, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L3'), 1, 'PEP-G3U1-L3-G1', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L3'), 2, 'PEP-G3U1-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答姓名', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L3'), 3, 'PEP-G3U1-L3-G3', '听音回答', 'LISTENING', '听问题，选择正确的回答', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U1-L3'), 4, 'PEP-G3U1-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 2: Colours
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 2, 'PEP-G3U2', '颜色', 'Colours', 3, '上册', 
'学习颜色相关词汇和句型',
ARRAY['认识颜色', '学会描述颜色', '学会询问颜色'],
ARRAY['red', 'blue', 'yellow', 'green', 'orange', 'purple', 'pink', 'brown', 'black', 'white', 'colour', 'color'],
ARRAY['What colour is it?', 'It''s red.', 'I see green.', 'Colour it blue.']);

-- Unit 2 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U2'), 1, 'PEP-G3U2-L1', '认识颜色', 'Colours', 'VOCABULARY',
'学习常见颜色的英文名称',
ARRAY['认读颜色单词', '听懂颜色名称', '能指认颜色'],
ARRAY['red', 'blue', 'yellow', 'green', 'orange'],
ARRAY['What colour is it?', 'It''s red.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U2'), 2, 'PEP-G3U2-L2', '更多颜色', 'More Colours', 'VOCABULARY',
'学习更多颜色的英文名称',
ARRAY['认读更多颜色单词', '区分不同颜色', '能描述物品颜色'],
ARRAY['purple', 'pink', 'brown', 'black', 'white'],
ARRAY['I see green.', 'Colour it blue.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U2'), 3, 'PEP-G3U2-L3', '颜色对话', 'Colour Dialogues', 'SPEAKING',
'学习询问和描述颜色',
ARRAY['学会询问颜色', '学会描述颜色', '能进行简单对话'],
ARRAY['colour', 'color', 'see', 'look'],
ARRAY['What colour is it?', 'It''s ...', 'I see ...'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L1'), 1, 'PEP-G3U2-L1-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与颜色配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L1'), 2, 'PEP-G3U2-L1-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的颜色', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L1'), 3, 'PEP-G3U2-L1-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L1'), 4, 'PEP-G3U2-L1-G4', '颜色涂色', 'WORD_MATCH', '根据单词给图片涂色', 2, 200, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L2'), 1, 'PEP-G3U2-L2-G1', '颜色配对', 'WORD_MATCH', '将颜色单词与颜色配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L2'), 2, 'PEP-G3U2-L2-G2', '听音选颜色', 'LISTENING', '听颜色单词，选择正确的颜色', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L2'), 3, 'PEP-G3U2-L2-G3', '颜色拼写', 'SPELLING', '拼写颜色单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L2'), 4, 'PEP-G3U2-L2-G4', '颜色分类', 'WORD_MATCH', '将物品按颜色分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L3'), 1, 'PEP-G3U2-L3-G1', '对话练习', 'DIALOGUE', '模拟对话询问和回答颜色', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L3'), 2, 'PEP-G3U2-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L3'), 3, 'PEP-G3U2-L3-G3', '看图说话', 'SPEAKING', '根据图片描述颜色', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U2-L3'), 4, 'PEP-G3U2-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 3: Look at me!
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 3, 'PEP-G3U3', '看我！', 'Look at Me!', 3, '上册', 
'学习身体部位相关词汇和句型',
ARRAY['认识身体部位', '学会描述身体', '学会表达感觉'],
ARRAY['face', 'ear', 'eye', 'nose', 'mouth', 'arm', 'hand', 'head', 'body', 'leg', 'foot'],
ARRAY['Look at me!', 'This is my face.', 'Touch your nose.', 'Clap your hands.']);

-- Unit 3 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U3'), 1, 'PEP-G3U3-L1', '脸部器官', 'Face Parts', 'VOCABULARY',
'学习脸部器官的英文名称',
ARRAY['认读脸部器官单词', '听懂器官名称', '能指认器官'],
ARRAY['face', 'ear', 'eye', 'nose', 'mouth'],
ARRAY['This is my face.', 'Look at me!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U3'), 2, 'PEP-G3U3-L2', '身体部位', 'Body Parts', 'VOCABULARY',
'学习身体部位的英文名称',
ARRAY['认读身体部位单词', '听懂部位名称', '能指认部位'],
ARRAY['arm', 'hand', 'head', 'body', 'leg', 'foot'],
ARRAY['This is my arm.', 'Touch your head.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U3'), 3, 'PEP-G3U3-L3', '身体指令', 'Body Commands', 'LISTENING',
'学习听懂和执行身体相关指令',
ARRAY['学会听懂指令', '学会执行动作', '能做出正确反应'],
ARRAY['touch', 'clap', 'wave', 'shake', 'stamp'],
ARRAY['Touch your nose.', 'Clap your hands.', 'Wave your arms.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L1'), 1, 'PEP-G3U3-L1-G1', '脸部器官配对', 'WORD_MATCH', '将脸部器官单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L1'), 2, 'PEP-G3U3-L1-G2', '听音指认', 'LISTENING', '听单词发音，点击正确的脸部器官', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L1'), 3, 'PEP-G3U3-L1-G3', '器官拼写', 'SPELLING', '根据图片拼写脸部器官单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L1'), 4, 'PEP-G3U3-L1-G4', '快速反应', 'LISTENING', '快速点击听到的脸部器官', 2, 60, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L2'), 1, 'PEP-G3U3-L2-G1', '身体部位配对', 'WORD_MATCH', '将身体部位单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L2'), 2, 'PEP-G3U3-L2-G2', '听音选部位', 'LISTENING', '听身体部位单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L2'), 3, 'PEP-G3U3-L2-G3', '部位拼写', 'SPELLING', '拼写身体部位单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L2'), 4, 'PEP-G3U3-L2-G4', '身体拼图', 'WORD_MATCH', '将身体部位拼成完整的人', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L3'), 1, 'PEP-G3U3-L3-G1', '听指令做动作', 'LISTENING', '听指令并点击正确的动作', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L3'), 2, 'PEP-G3U3-L3-G2', '指令排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的指令', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L3'), 3, 'PEP-G3U3-L3-G3', '快速反应', 'LISTENING', '快速执行听到的指令', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U3-L3'), 4, 'PEP-G3U3-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 4: We love animals
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 4, 'PEP-G3U4', '我们爱动物', 'We Love Animals', 3, '上册', 
'学习动物相关词汇和句型',
ARRAY['认识常见动物', '学会描述动物', '学会表达喜好'],
ARRAY['cat', 'dog', 'monkey', 'duck', 'pig', 'panda', 'bird', 'bear', 'elephant', 'tiger', 'zoo'],
ARRAY['What''s this?', 'It''s a ...', 'I like ...', 'It''s cool!', 'Look at that elephant!']);

-- Unit 4 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U4'), 1, 'PEP-G3U4-L1', '常见动物', 'Common Animals', 'VOCABULARY',
'学习常见动物的英文名称',
ARRAY['认读动物单词', '听懂动物名称', '能指认动物'],
ARRAY['cat', 'dog', 'monkey', 'duck', 'pig'],
ARRAY['What''s this?', 'It''s a cat.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U4'), 2, 'PEP-G3U4-L2', '野生动物', 'Wild Animals', 'VOCABULARY',
'学习野生动物的英文名称',
ARRAY['认读野生动物单词', '区分不同动物', '能描述动物'],
ARRAY['panda', 'bird', 'bear', 'elephant', 'tiger', 'zoo'],
ARRAY['Look at that elephant!', 'It''s so big!'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U4'), 3, 'PEP-G3U4-L3', '我喜欢动物', 'I Like Animals', 'SPEAKING',
'学习表达对动物的喜好',
ARRAY['学会表达喜好', '学会询问喜好', '能进行简单对话'],
ARRAY['like', 'love', 'cool', 'cute', 'funny'],
ARRAY['I like pandas.', 'Do you like dogs?', 'Yes, I do. / No, I don''t.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L1'), 1, 'PEP-G3U4-L1-G1', '动物配对', 'WORD_MATCH', '将动物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L1'), 2, 'PEP-G3U4-L1-G2', '听音辨动物', 'LISTENING', '听动物叫声或单词，选择正确的动物', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L1'), 3, 'PEP-G3U4-L1-G3', '动物拼写', 'SPELLING', '根据图片拼写动物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L1'), 4, 'PEP-G3U4-L1-G4', '动物消消乐', 'WORD_MATCH', '找到相同的动物单词配对消除', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L2'), 1, 'PEP-G3U4-L2-G1', '动物配对', 'WORD_MATCH', '将动物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L2'), 2, 'PEP-G3U4-L2-G2', '听音选动物', 'LISTENING', '听动物单词，选择正确的动物', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L2'), 3, 'PEP-G3U4-L2-G3', '动物特征', 'READING', '阅读动物描述，选择正确的动物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L2'), 4, 'PEP-G3U4-L2-G4', '动物分类', 'WORD_MATCH', '将动物按特征分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L3'), 1, 'PEP-G3U4-L3-G1', '表达喜好', 'SPEAKING', '练习表达喜欢和不喜欢动物', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L3'), 2, 'PEP-G3U4-L3-G2', '对话练习', 'DIALOGUE', '模拟对话询问和回答喜好', 2, 200, 100, 60, 8, 16, 8),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L3'), 3, 'PEP-G3U4-L3-G3', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U4-L3'), 4, 'PEP-G3U4-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 5: Let's eat!
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 5, 'PEP-G3U5', '我们吃吧！', 'Let''s Eat!', 3, '上册', 
'学习食物相关词汇和句型',
ARRAY['认识常见食物', '学会描述食物', '学会表达喜好和需求'],
ARRAY['bread', 'juice', 'egg', 'milk', 'water', 'cake', 'fish', 'rice', 'some', 'thanks', 'thank you'],
ARRAY['I''d like some juice, please.', 'Here you are.', 'Thanks.', 'Have some bread.']);

-- Unit 5 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U5'), 1, 'PEP-G3U5-L1', '食物和饮料', 'Food and Drinks', 'VOCABULARY',
'学习食物和饮料的英文名称',
ARRAY['认读食物和饮料单词', '听懂食物名称', '能指认食物'],
ARRAY['bread', 'juice', 'egg', 'milk', 'water'],
ARRAY['What''s this?', 'It''s bread.', 'I''d like some juice.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U5'), 2, 'PEP-G3U5-L2', '更多食物', 'More Food', 'VOCABULARY',
'学习更多食物的英文名称',
ARRAY['认读更多食物单词', '区分不同食物', '能描述食物'],
ARRAY['cake', 'fish', 'rice', 'some'],
ARRAY['Have some bread.', 'I''d like some cake.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U5'), 3, 'PEP-G3U5-L3', '点餐对话', 'Ordering Food', 'SPEAKING',
'学习点餐相关句型',
ARRAY['学会表达需求', '学会礼貌用语', '能进行简单对话'],
ARRAY['please', 'thanks', 'thank you', 'here you are'],
ARRAY['I''d like some ..., please.', 'Here you are.', 'Thanks.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L1'), 1, 'PEP-G3U5-L1-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L1'), 2, 'PEP-G3U5-L1-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L1'), 3, 'PEP-G3U5-L1-G3', '食物拼写', 'SPELLING', '拼写食物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L1'), 4, 'PEP-G3U5-L1-G4', '食物分类', 'WORD_MATCH', '将食物按类别分类', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L2'), 1, 'PEP-G3U5-L2-G1', '食物配对', 'WORD_MATCH', '将食物单词与图片配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L2'), 2, 'PEP-G3U5-L2-G2', '听音选食物', 'LISTENING', '听食物单词，选择正确的图片', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L2'), 3, 'PEP-G3U5-L2-G3', '食物拼写', 'SPELLING', '拼写食物单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L2'), 4, 'PEP-G3U5-L2-G4', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L3'), 1, 'PEP-G3U5-L3-G1', '句子排序', 'SENTENCE_BUILD', '将打乱的单词排列成正确的句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L3'), 2, 'PEP-G3U5-L3-G2', '对话练习', 'DIALOGUE', '模拟对话点餐', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L3'), 3, 'PEP-G3U5-L3-G3', '口语练习', 'SPEAKING', '跟读礼貌用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U5-L3'), 4, 'PEP-G3U5-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);

-- =============================================
-- Unit 6: Happy birthday!
-- =============================================

INSERT INTO course_units (edition_id, unit_number, unit_code, unit_name, unit_name_en, grade, semester, description, learning_objectives, key_vocabulary, key_sentences) VALUES
((SELECT id FROM textbook_editions WHERE edition_code = 'PEP'), 6, 'PEP-G3U6', '生日快乐！', 'Happy Birthday!', 3, '上册', 
'学习数字和生日相关词汇和句型',
ARRAY['认读数字1-10', '学会询问年龄', '学会表达祝福'],
ARRAY['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten', 'birthday', 'how old', 'are', 'you'],
ARRAY['How old are you?', 'I''m six years old.', 'Happy birthday!', 'This one, please.']);

-- Unit 6 Lesson 1-3
INSERT INTO lessons (unit_id, lesson_number, lesson_code, lesson_name, lesson_name_en, lesson_type, description, learning_objectives, key_vocabulary, key_sentences, duration_minutes) VALUES
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U6'), 1, 'PEP-G3U6-L1', '数字1-5', 'Numbers 1-5', 'VOCABULARY',
'学习数字1-5',
ARRAY['认读数字1-5', '听懂数字', '能数数'],
ARRAY['one', 'two', 'three', 'four', 'five'],
ARRAY['How many?', 'One, two, three...'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U6'), 2, 'PEP-G3U6-L2', '数字6-10', 'Numbers 6-10', 'VOCABULARY',
'学习数字6-10',
ARRAY['认读数字6-10', '听懂数字', '能数数'],
ARRAY['six', 'seven', 'eight', 'nine', 'ten'],
ARRAY['How old are you?', 'I''m six years old.'],
40),
((SELECT id FROM course_units WHERE unit_code = 'PEP-G3U6'), 3, 'PEP-G3U6-L3', '生日祝福', 'Birthday Wishes', 'SPEAKING',
'学习表达生日祝福',
ARRAY['学会表达祝福', '学会询问年龄', '能进行简单对话'],
ARRAY['birthday', 'happy', 'how old', 'years old'],
ARRAY['Happy birthday!', 'How old are you?', 'I''m ... years old.'],
40);

-- Lesson 1-3 游戏
INSERT INTO game_levels (lesson_id, game_number, game_code, game_name, game_type, description, difficulty, time_limit, max_score, pass_score, stamina_cost, experience_reward, coin_reward) VALUES
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L1'), 1, 'PEP-G3U6-L1-G1', '数字配对', 'WORD_MATCH', '将数字单词与数字配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L1'), 2, 'PEP-G3U6-L1-G2', '听音选数字', 'LISTENING', '听数字发音，选择正确的数字', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L1'), 3, 'PEP-G3U6-L1-G3', '数数游戏', 'LISTENING', '数一数有多少个物品', 2, 150, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L1'), 4, 'PEP-G3U6-L1-G4', '数字拼写', 'SPELLING', '拼写数字单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L2'), 1, 'PEP-G3U6-L2-G1', '数字配对', 'WORD_MATCH', '将数字单词与数字配对', 2, 120, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L2'), 2, 'PEP-G3U6-L2-G2', '听音选数字', 'LISTENING', '听数字发音，选择正确的数字', 2, 90, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L2'), 3, 'PEP-G3U6-L2-G3', '数数游戏', 'LISTENING', '数一数有多少个物品', 2, 150, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L2'), 4, 'PEP-G3U6-L2-G4', '数字拼写', 'SPELLING', '拼写数字单词', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L3'), 1, 'PEP-G3U6-L3-G1', '对话练习', 'DIALOGUE', '模拟对话询问和回答年龄', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L3'), 2, 'PEP-G3U6-L3-G2', '句子构建', 'SENTENCE_BUILD', '用给定的单词构建句子', 2, 150, 100, 60, 6, 12, 6),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L3'), 3, 'PEP-G3U6-L3-G3', '口语练习', 'SPEAKING', '跟读生日祝福用语', 2, 180, 100, 60, 7, 14, 7),
((SELECT id FROM lessons WHERE lesson_code = 'PEP-G3U6-L3'), 4, 'PEP-G3U6-L3-G4', '综合挑战', 'WORD_MATCH', '综合运用本单元所学知识', 2, 200, 100, 70, 8, 16, 8);
