-- 单词数据插入脚本
-- 小学1-6年级单词库

-- 一年级单词（基础词汇）
INSERT INTO vocabulary (word, phonetic, meaning, stage, grade, category, difficulty, example_sentence, example_translation, image_url, audio_url) VALUES
('apple', '/ˈæpl/', '苹果', 'PRIMARY', 1, 'FOOD', 1, 'I like apples.', '我喜欢苹果。', 'images/words/apple.jpg', 'audio/words/apple.mp3'),
('banana', '/bəˈnænə/', '香蕉', 'PRIMARY', 1, 'FOOD', 1, 'This is a banana.', '这是一个香蕉。', 'images/words/banana.jpg', 'audio/words/banana.mp3'),
('cat', '/kæt/', '猫', 'PRIMARY', 1, 'ANIMAL', 1, 'The cat is cute.', '这只猫很可爱。', 'images/words/cat.jpg', 'audio/words/cat.mp3'),
('dog', '/dɔːɡ/', '狗', 'PRIMARY', 1, 'ANIMAL', 1, 'I have a dog.', '我有一只狗。', 'images/words/dog.jpg', 'audio/words/dog.mp3'),
('egg', '/eɡ/', '鸡蛋', 'PRIMARY', 1, 'FOOD', 1, 'I eat an egg for breakfast.', '我早餐吃一个鸡蛋。', 'images/words/egg.jpg', 'audio/words/egg.mp3'),
('fish', '/fɪʃ/', '鱼', 'PRIMARY', 1, 'ANIMAL', 1, 'The fish is swimming.', '鱼在游泳。', 'images/words/fish.jpg', 'audio/words/fish.mp3'),
('girl', '/ɡɜːl/', '女孩', 'PRIMARY', 1, 'PEOPLE', 1, 'She is a girl.', '她是一个女孩。', 'images/words/girl.jpg', 'audio/words/girl.mp3'),
('boy', '/bɔɪ/', '男孩', 'PRIMARY', 1, 'PEOPLE', 1, 'He is a boy.', '他是一个男孩。', 'images/words/boy.jpg', 'audio/words/boy.mp3'),
('hand', '/hænd/', '手', 'PRIMARY', 1, 'BODY', 1, 'Wash your hands.', '洗你的手。', 'images/words/hand.jpg', 'audio/words/hand.mp3'),
('ice', '/aɪs/', '冰', 'PRIMARY', 1, 'NATURE', 1, 'The ice is cold.', '冰很冷。', 'images/words/ice.jpg', 'audio/words/ice.mp3'),
('juice', '/dʒuːs/', '果汁', 'PRIMARY', 1, 'FOOD', 1, 'I drink juice.', '我喝果汁。', 'images/words/juice.jpg', 'audio/words/juice.mp3'),
('kite', '/kaɪt/', '风筝', 'PRIMARY', 1, 'TOY', 1, 'I fly a kite.', '我放风筝。', 'images/words/kite.jpg', 'audio/words/kite.mp3'),
('lion', '/ˈlaɪən/', '狮子', 'PRIMARY', 1, 'ANIMAL', 1, 'The lion is strong.', '狮子很强壮。', 'images/words/lion.jpg', 'audio/words/lion.mp3'),
('monkey', '/ˈmʌŋki/', '猴子', 'PRIMARY', 1, 'ANIMAL', 1, 'The monkey is funny.', '猴子很有趣。', 'images/words/monkey.jpg', 'audio/words/monkey.mp3'),
('nose', '/nəʊz/', '鼻子', 'PRIMARY', 1, 'BODY', 1, 'Touch your nose.', '摸摸你的鼻子。', 'images/words/nose.jpg', 'audio/words/nose.mp3'),
('orange', '/ˈɔːrɪndʒ/', '橙子', 'PRIMARY', 1, 'FOOD', 1, 'I like oranges.', '我喜欢橙子。', 'images/words/orange.jpg', 'audio/words/orange.mp3'),
('pig', '/pɪɡ/', '猪', 'PRIMARY', 1, 'ANIMAL', 1, 'The pig is pink.', '猪是粉红色的。', 'images/words/pig.jpg', 'audio/words/pig.mp3'),
('queen', '/kwiːn/', '女王', 'PRIMARY', 1, 'PEOPLE', 1, 'The queen is kind.', '女王很善良。', 'images/words/queen.jpg', 'audio/words/queen.mp3'),
('rabbit', '/ˈræbɪt/', '兔子', 'PRIMARY', 1, 'ANIMAL', 1, 'The rabbit is white.', '兔子是白色的。', 'images/words/rabbit.jpg', 'audio/words/rabbit.mp3'),
('sun', '/sʌn/', '太阳', 'PRIMARY', 1, 'NATURE', 1, 'The sun is bright.', '太阳很亮。', 'images/words/sun.jpg', 'audio/words/sun.mp3'),
('tree', '/triː/', '树', 'PRIMARY', 1, 'NATURE', 1, 'The tree is tall.', '树很高。', 'images/words/tree.jpg', 'audio/words/tree.mp3'),
('umbrella', '/ʌmˈbrelə/', '雨伞', 'PRIMARY', 1, 'OBJECT', 1, 'I have an umbrella.', '我有一把雨伞。', 'images/words/umbrella.jpg', 'audio/words/umbrella.mp3'),
('water', '/ˈwɔːtər/', '水', 'PRIMARY', 1, 'FOOD', 1, 'I drink water.', '我喝水。', 'images/words/water.jpg', 'audio/words/water.mp3'),
('book', '/bʊk/', '书', 'PRIMARY', 1, 'OBJECT', 1, 'I read a book.', '我读书。', 'images/words/book.jpg', 'audio/words/book.mp3'),
('pen', '/pen/', '钢笔', 'PRIMARY', 1, 'OBJECT', 1, 'This is my pen.', '这是我的钢笔。', 'images/words/pen.jpg', 'audio/words/pen.mp3'),
('red', '/red/', '红色', 'PRIMARY', 1, 'COLOR', 1, 'The apple is red.', '苹果是红色的。', 'images/words/red.jpg', 'audio/words/red.mp3'),
('blue', '/bluː/', '蓝色', 'PRIMARY', 1, 'COLOR', 1, 'The sky is blue.', '天空是蓝色的。', 'images/words/blue.jpg', 'audio/words/blue.mp3'),
('green', '/ɡriːn/', '绿色', 'PRIMARY', 1, 'COLOR', 1, 'The grass is green.', '草是绿色的。', 'images/words/green.jpg', 'audio/words/green.mp3'),
('one', '/wʌn/', '一', 'PRIMARY', 1, 'NUMBER', 1, 'I have one apple.', '我有一个苹果。', 'images/words/one.jpg', 'audio/words/one.mp3'),
('two', '/tuː/', '二', 'PRIMARY', 1, 'NUMBER', 1, 'I have two hands.', '我有两只手。', 'images/words/two.jpg', 'audio/words/two.mp3'),
('three', '/θriː/', '三', 'PRIMARY', 1, 'NUMBER', 1, 'There are three birds.', '有三只鸟。', 'images/words/three.jpg', 'audio/words/three.mp3'),
('hello', '/həˈləʊ/', '你好', 'PRIMARY', 1, 'GREETING', 1, 'Hello, how are you?', '你好，你好吗？', 'images/words/hello.jpg', 'audio/words/hello.mp3'),
('mother', '/ˈmʌðər/', '妈妈', 'PRIMARY', 1, 'FAMILY', 1, 'I love my mother.', '我爱我的妈妈。', 'images/words/mother.jpg', 'audio/words/mother.mp3'),
('father', '/ˈfɑːðər/', '爸爸', 'PRIMARY', 1, 'FAMILY', 1, 'My father is tall.', '我的爸爸很高。', 'images/words/father.jpg', 'audio/words/father.mp3')
ON CONFLICT (word) DO NOTHING;

-- 二年级单词（日常生活）
INSERT INTO vocabulary (word, phonetic, meaning, stage, grade, category, difficulty, example_sentence, example_translation, image_url, audio_url) VALUES
('sister', '/ˈsɪstər/', '姐妹', 'PRIMARY', 2, 'FAMILY', 1, 'My sister is kind.', '我的姐妹很善良。', 'images/words/sister.jpg', 'audio/words/sister.mp3'),
('brother', '/ˈbrʌðər/', '兄弟', 'PRIMARY', 2, 'FAMILY', 1, 'My brother is young.', '我的兄弟很年轻。', 'images/words/brother.jpg', 'audio/words/brother.mp3'),
('family', '/ˈfæməli/', '家庭', 'PRIMARY', 2, 'FAMILY', 1, 'I love my family.', '我爱我的家庭。', 'images/words/family.jpg', 'audio/words/family.mp3'),
('friend', '/frend/', '朋友', 'PRIMARY', 2, 'PEOPLE', 1, 'He is my friend.', '他是我的朋友。', 'images/words/friend.jpg', 'audio/words/friend.mp3'),
('teacher', '/ˈtiːtʃər/', '老师', 'PRIMARY', 2, 'PEOPLE', 1, 'The teacher is nice.', '老师很好。', 'images/words/teacher.jpg', 'audio/words/teacher.mp3'),
('student', '/ˈstjuːdnt/', '学生', 'PRIMARY', 2, 'PEOPLE', 1, 'I am a student.', '我是一个学生。', 'images/words/student.jpg', 'audio/words/student.mp3'),
('school', '/skuːl/', '学校', 'PRIMARY', 2, 'PLACE', 1, 'I go to school.', '我去上学。', 'images/words/school.jpg', 'audio/words/school.mp3'),
('classroom', '/ˈklɑːsruːm/', '教室', 'PRIMARY', 2, 'PLACE', 1, 'We are in the classroom.', '我们在教室里。', 'images/words/classroom.jpg', 'audio/words/classroom.mp3'),
('desk', '/desk/', '书桌', 'PRIMARY', 2, 'OBJECT', 1, 'This is my desk.', '这是我的书桌。', 'images/words/desk.jpg', 'audio/words/desk.mp3'),
('chair', '/tʃeər/', '椅子', 'PRIMARY', 2, 'OBJECT', 1, 'Sit on the chair.', '坐在椅子上。', 'images/words/chair.jpg', 'audio/words/chair.mp3'),
('morning', '/ˈmɔːnɪŋ/', '早晨', 'PRIMARY', 2, 'TIME', 1, 'Good morning!', '早上好！', 'images/words/morning.jpg', 'audio/words/morning.mp3'),
('afternoon', '/ˌɑːftərˈnuːn/', '下午', 'PRIMARY', 2, 'TIME', 1, 'Good afternoon!', '下午好！', 'images/words/afternoon.jpg', 'audio/words/afternoon.mp3'),
('evening', '/ˈiːvnɪŋ/', '傍晚', 'PRIMARY', 2, 'TIME', 1, 'Good evening!', '晚上好！', 'images/words/evening.jpg', 'audio/words/evening.mp3'),
('night', '/naɪt/', '夜晚', 'PRIMARY', 2, 'TIME', 1, 'Good night!', '晚安！', 'images/words/night.jpg', 'audio/words/night.mp3'),
('today', '/təˈdeɪ/', '今天', 'PRIMARY', 2, 'TIME', 1, 'Today is Monday.', '今天是星期一。', 'images/words/today.jpg', 'audio/words/today.mp3'),
('happy', '/ˈhæpi/', '快乐的', 'PRIMARY', 2, 'ADJECTIVE', 1, 'I am happy.', '我很快乐。', 'images/words/happy.jpg', 'audio/words/happy.mp3'),
('sad', '/sæd/', '悲伤的', 'PRIMARY', 2, 'ADJECTIVE', 1, 'He is sad.', '他很悲伤。', 'images/words/sad.jpg', 'audio/words/sad.mp3'),
('big', '/bɪɡ/', '大的', 'PRIMARY', 2, 'ADJECTIVE', 1, 'The elephant is big.', '大象很大。', 'images/words/big.jpg', 'audio/words/big.mp3'),
('small', '/smɔːl/', '小的', 'PRIMARY', 2, 'ADJECTIVE', 1, 'The mouse is small.', '老鼠很小。', 'images/words/small.jpg', 'audio/words/small.mp3'),
('tall', '/tɔːl/', '高的', 'PRIMARY', 2, 'ADJECTIVE', 1, 'The tree is tall.', '树很高。', 'images/words/tall.jpg', 'audio/words/tall.mp3')
ON CONFLICT (word) DO NOTHING;

-- 三年级单词（自然与动物）
INSERT INTO vocabulary (word, phonetic, meaning, stage, grade, category, difficulty, example_sentence, example_translation, image_url, audio_url) VALUES
('bird', '/bɜːd/', '鸟', 'PRIMARY', 3, 'ANIMAL', 1, 'The bird can fly.', '鸟会飞。', 'images/words/bird.jpg', 'audio/words/bird.mp3'),
('elephant', '/ˈelɪfənt/', '大象', 'PRIMARY', 3, 'ANIMAL', 2, 'The elephant has a long nose.', '大象有长鼻子。', 'images/words/elephant.jpg', 'audio/words/elephant.mp3'),
('tiger', '/ˈtaɪɡər/', '老虎', 'PRIMARY', 3, 'ANIMAL', 2, 'The tiger is strong.', '老虎很强壮。', 'images/words/tiger.jpg', 'audio/words/tiger.mp3'),
('bear', '/beər/', '熊', 'PRIMARY', 3, 'ANIMAL', 2, 'The bear likes honey.', '熊喜欢蜂蜜。', 'images/words/bear.jpg', 'audio/words/bear.mp3'),
('flower', '/ˈflaʊər/', '花', 'PRIMARY', 3, 'NATURE', 1, 'The flower is beautiful.', '花很美丽。', 'images/words/flower.jpg', 'audio/words/flower.mp3'),
('grass', '/ɡrɑːs/', '草', 'PRIMARY', 3, 'NATURE', 1, 'The grass is green.', '草是绿色的。', 'images/words/grass.jpg', 'audio/words/grass.mp3'),
('mountain', '/ˈmaʊntən/', '山', 'PRIMARY', 3, 'NATURE', 2, 'The mountain is high.', '山很高。', 'images/words/mountain.jpg', 'audio/words/mountain.mp3'),
('river', '/ˈrɪvər/', '河流', 'PRIMARY', 3, 'NATURE', 2, 'The river is long.', '河流很长。', 'images/words/river.jpg', 'audio/words/river.mp3'),
('sky', '/skaɪ/', '天空', 'PRIMARY', 3, 'NATURE', 1, 'The sky is blue.', '天空是蓝色的。', 'images/words/sky.jpg', 'audio/words/sky.mp3'),
('cloud', '/klaʊd/', '云', 'PRIMARY', 3, 'NATURE', 1, 'The cloud is white.', '云是白色的。', 'images/words/cloud.jpg', 'audio/words/cloud.mp3'),
('rain', '/reɪn/', '雨', 'PRIMARY', 3, 'NATURE', 1, 'It is raining.', '正在下雨。', 'images/words/rain.jpg', 'audio/words/rain.mp3'),
('snow', '/snəʊ/', '雪', 'PRIMARY', 3, 'NATURE', 1, 'The snow is white.', '雪是白色的。', 'images/words/snow.jpg', 'audio/words/snow.mp3'),
('spring', '/sprɪŋ/', '春天', 'PRIMARY', 3, 'SEASON', 2, 'Spring is warm.', '春天很温暖。', 'images/words/spring.jpg', 'audio/words/spring.mp3'),
('summer', '/ˈsʌmər/', '夏天', 'PRIMARY', 3, 'SEASON', 2, 'Summer is hot.', '夏天很热。', 'images/words/summer.jpg', 'audio/words/summer.mp3'),
('autumn', '/ˈɔːtəm/', '秋天', 'PRIMARY', 3, 'SEASON', 2, 'Autumn is cool.', '秋天很凉爽。', 'images/words/autumn.jpg', 'audio/words/autumn.mp3'),
('winter', '/ˈwɪntər/', '冬天', 'PRIMARY', 3, 'SEASON', 2, 'Winter is cold.', '冬天很冷。', 'images/words/winter.jpg', 'audio/words/winter.mp3'),
('hot', '/hɒt/', '热的', 'PRIMARY', 3, 'ADJECTIVE', 1, 'The water is hot.', '水很热。', 'images/words/hot.jpg', 'audio/words/hot.mp3'),
('cold', '/kəʊld/', '冷的', 'PRIMARY', 3, 'ADJECTIVE', 1, 'The ice is cold.', '冰很冷。', 'images/words/cold.jpg', 'audio/words/cold.mp3'),
('beautiful', '/ˈbjuːtɪfl/', '美丽的', 'PRIMARY', 3, 'ADJECTIVE', 2, 'The flower is beautiful.', '花很美丽。', 'images/words/beautiful.jpg', 'audio/words/beautiful.mp3'),
('fast', '/fɑːst/', '快的', 'PRIMARY', 3, 'ADJECTIVE', 1, 'The car is fast.', '汽车很快。', 'images/words/fast.jpg', 'audio/words/fast.mp3')
ON CONFLICT (word) DO NOTHING;

-- 四年级单词（学校与活动）
INSERT INTO vocabulary (word, phonetic, meaning, stage, grade, category, difficulty, example_sentence, example_translation, image_url, audio_url) VALUES
('English', '/ˈɪŋɡlɪʃ/', '英语', 'PRIMARY', 4, 'SUBJECT', 1, 'I study English.', '我学习英语。', 'images/words/english.jpg', 'audio/words/english.mp3'),
('Chinese', '/tʃaɪˈniːz/', '中文', 'PRIMARY', 4, 'SUBJECT', 1, 'I speak Chinese.', '我说中文。', 'images/words/chinese.jpg', 'audio/words/chinese.mp3'),
('math', '/mæθ/', '数学', 'PRIMARY', 4, 'SUBJECT', 1, 'I like math.', '我喜欢数学。', 'images/words/math.jpg', 'audio/words/math.mp3'),
('music', '/ˈmjuːzɪk/', '音乐', 'PRIMARY', 4, 'SUBJECT', 1, 'I love music.', '我爱音乐。', 'images/words/music.jpg', 'audio/words/music.mp3'),
('art', '/ɑːt/', '美术', 'PRIMARY', 4, 'SUBJECT', 1, 'I study art.', '我学习美术。', 'images/words/art.jpg', 'audio/words/art.mp3'),
('science', '/ˈsaɪəns/', '科学', 'PRIMARY', 4, 'SUBJECT', 2, 'Science is interesting.', '科学很有趣。', 'images/words/science.jpg', 'audio/words/science.mp3'),
('football', '/ˈfʊtbɔːl/', '足球', 'PRIMARY', 4, 'SPORT', 2, 'I play football.', '我踢足球。', 'images/words/football.jpg', 'audio/words/football.mp3'),
('basketball', '/ˈbɑːskɪtbɔːl/', '篮球', 'PRIMARY', 4, 'SPORT', 2, 'I like basketball.', '我喜欢篮球。', 'images/words/basketball.jpg', 'audio/words/basketball.mp3'),
('swimming', '/ˈswɪmɪŋ/', '游泳', 'PRIMARY', 4, 'SPORT', 2, 'I go swimming.', '我去游泳。', 'images/words/swimming.jpg', 'audio/words/swimming.mp3'),
('running', '/ˈrʌnɪŋ/', '跑步', 'PRIMARY', 4, 'SPORT', 1, 'I like running.', '我喜欢跑步。', 'images/words/running.jpg', 'audio/words/running.mp3'),
('dancing', '/ˈdɑːnsɪŋ/', '跳舞', 'PRIMARY', 4, 'ACTIVITY', 2, 'She is dancing.', '她在跳舞。', 'images/words/dancing.jpg', 'audio/words/dancing.mp3'),
('singing', '/ˈsɪŋɪŋ/', '唱歌', 'PRIMARY', 4, 'ACTIVITY', 1, 'He is singing.', '他在唱歌。', 'images/words/singing.jpg', 'audio/words/singing.mp3'),
('reading', '/ˈriːdɪŋ/', '阅读', 'PRIMARY', 4, 'ACTIVITY', 1, 'I like reading.', '我喜欢阅读。', 'images/words/reading.jpg', 'audio/words/reading.mp3'),
('writing', '/ˈraɪtɪŋ/', '写作', 'PRIMARY', 4, 'ACTIVITY', 1, 'I am writing.', '我在写作。', 'images/words/writing.jpg', 'audio/words/writing.mp3'),
('computer', '/kəmˈpjuːtər/', '电脑', 'PRIMARY', 4, 'TECHNOLOGY', 2, 'I use a computer.', '我使用电脑。', 'images/words/computer.jpg', 'audio/words/computer.mp3'),
('phone', '/fəʊn/', '电话', 'PRIMARY', 4, 'TECHNOLOGY', 1, 'I have a phone.', '我有一个电话。', 'images/words/phone.jpg', 'audio/words/phone.mp3'),
('breakfast', '/ˈbrekfəst/', '早餐', 'PRIMARY', 4, 'FOOD', 2, 'I eat breakfast.', '我吃早餐。', 'images/words/breakfast.jpg', 'audio/words/breakfast.mp3'),
('lunch', '/lʌntʃ/', '午餐', 'PRIMARY', 4, 'FOOD', 1, 'I have lunch.', '我吃午餐。', 'images/words/lunch.jpg', 'audio/words/lunch.mp3'),
('dinner', '/ˈdɪnər/', '晚餐', 'PRIMARY', 4, 'FOOD', 1, 'We eat dinner.', '我们吃晚餐。', 'images/words/dinner.jpg', 'audio/words/dinner.mp3'),
('kitchen', '/ˈkɪtʃɪn/', '厨房', 'PRIMARY', 4, 'PLACE', 2, 'Mom is in the kitchen.', '妈妈在厨房。', 'images/words/kitchen.jpg', 'audio/words/kitchen.mp3')
ON CONFLICT (word) DO NOTHING;

-- 五年级单词（日常生活进阶）
INSERT INTO vocabulary (word, phonetic, meaning, stage, grade, category, difficulty, example_sentence, example_translation, image_url, audio_url) VALUES
('delicious', '/dɪˈlɪʃəs/', '美味的', 'PRIMARY', 5, 'ADJECTIVE', 2, 'The food is delicious.', '食物很美味。', 'images/words/delicious.jpg', 'audio/words/delicious.mp3'),
('favorite', '/ˈfeɪvərɪt/', '最喜欢的', 'PRIMARY', 5, 'ADJECTIVE', 2, 'What is your favorite color?', '你最喜欢的颜色是什么？', 'images/words/favorite.jpg', 'audio/words/favorite.mp3'),
('different', '/ˈdɪfrənt/', '不同的', 'PRIMARY', 5, 'ADJECTIVE', 2, 'They are different.', '它们是不同的。', 'images/words/different.jpg', 'audio/words/different.mp3'),
('important', '/ɪmˈpɔːtnt/', '重要的', 'PRIMARY', 5, 'ADJECTIVE', 2, 'This is important.', '这很重要。', 'images/words/important.jpg', 'audio/words/important.mp3'),
('interesting', '/ˈɪntrəstɪŋ/', '有趣的', 'PRIMARY', 5, 'ADJECTIVE', 2, 'The book is interesting.', '这本书很有趣。', 'images/words/interesting.jpg', 'audio/words/interesting.mp3'),
('difficult', '/ˈdɪfɪkəlt/', '困难的', 'PRIMARY', 5, 'ADJECTIVE', 2, 'The question is difficult.', '这个问题很难。', 'images/words/difficult.jpg', 'audio/words/difficult.mp3'),
('easy', '/ˈiːzi/', '容易的', 'PRIMARY', 5, 'ADJECTIVE', 1, 'This is easy.', '这很容易。', 'images/words/easy.jpg', 'audio/words/easy.mp3'),
('expensive', '/ɪkˈspensɪv/', '昂贵的', 'PRIMARY', 5, 'ADJECTIVE', 3, 'The car is expensive.', '这辆车很贵。', 'images/words/expensive.jpg', 'audio/words/expensive.mp3'),
('cheap', '/tʃiːp/', '便宜的', 'PRIMARY', 5, 'ADJECTIVE', 1, 'It is cheap.', '它很便宜。', 'images/words/cheap.jpg', 'audio/words/cheap.mp3'),
('healthy', '/ˈhelθi/', '健康的', 'PRIMARY', 5, 'ADJECTIVE', 2, 'I am healthy.', '我很健康。', 'images/words/healthy.jpg', 'audio/words/healthy.mp3'),
('sick', '/sɪk/', '生病的', 'PRIMARY', 5, 'ADJECTIVE', 1, 'He is sick.', '他生病了。', 'images/words/sick.jpg', 'audio/words/sick.mp3'),
('doctor', '/ˈdɒktər/', '医生', 'PRIMARY', 5, 'JOB', 2, 'The doctor is kind.', '医生很善良。', 'images/words/doctor.jpg', 'audio/words/doctor.mp3'),
('nurse', '/nɜːs/', '护士', 'PRIMARY', 5, 'JOB', 1, 'She is a nurse.', '她是一名护士。', 'images/words/nurse.jpg', 'audio/words/nurse.mp3'),
('police', '/pəˈliːs/', '警察', 'PRIMARY', 5, 'JOB', 2, 'The police help people.', '警察帮助人们。', 'images/words/police.jpg', 'audio/words/police.mp3'),
('driver', '/ˈdraɪvər/', '司机', 'PRIMARY', 5, 'JOB', 1, 'He is a driver.', '他是一名司机。', 'images/words/driver.jpg', 'audio/words/driver.mp3'),
('farmer', '/ˈfɑːmər/', '农民', 'PRIMARY', 5, 'JOB', 1, 'The farmer works hard.', '农民工作很辛苦。', 'images/words/farmer.jpg', 'audio/words/farmer.mp3'),
('travel', '/ˈtrævl/', '旅行', 'PRIMARY', 5, 'ACTIVITY', 2, 'I like to travel.', '我喜欢旅行。', 'images/words/travel.jpg', 'audio/words/travel.mp3'),
('vacation', '/vəˈkeɪʃn/', '假期', 'PRIMARY', 5, 'TIME', 2, 'I am on vacation.', '我在度假。', 'images/words/vacation.jpg', 'audio/words/vacation.mp3'),
('usually', '/ˈjuːʒuəli/', '通常', 'PRIMARY', 5, 'ADVERB', 2, 'I usually wake up early.', '我通常起得很早。', 'images/words/usually.jpg', 'audio/words/usually.mp3'),
('always', '/ˈɔːlweɪz/', '总是', 'PRIMARY', 5, 'ADVERB', 1, 'I always do my homework.', '我总是做作业。', 'images/words/always.jpg', 'audio/words/always.mp3')
ON CONFLICT (word) DO NOTHING;

-- 六年级单词（高级词汇）
INSERT INTO vocabulary (word, phonetic, meaning, stage, grade, category, difficulty, example_sentence, example_translation, image_url, audio_url) VALUES
('environment', '/ɪnˈvaɪrənmənt/', '环境', 'PRIMARY', 6, 'TOPIC', 3, 'We should protect the environment.', '我们应该保护环境。', 'images/words/environment.jpg', 'audio/words/environment.mp3'),
('pollution', '/pəˈluːʃn/', '污染', 'PRIMARY', 6, 'TOPIC', 3, 'Air pollution is bad.', '空气污染很糟糕。', 'images/words/pollution.jpg', 'audio/words/pollution.mp3'),
('protect', '/prəˈtekt/', '保护', 'PRIMARY', 6, 'VERB', 2, 'We protect animals.', '我们保护动物。', 'images/words/protect.jpg', 'audio/words/protect.mp3'),
('recycle', '/ˌriːˈsaɪkl/', '回收利用', 'PRIMARY', 6, 'VERB', 3, 'We should recycle paper.', '我们应该回收纸张。', 'images/words/recycle.jpg', 'audio/words/recycle.mp3'),
('energy', '/ˈenədʒi/', '能源', 'PRIMARY', 6, 'TOPIC', 3, 'We need energy.', '我们需要能源。', 'images/words/energy.jpg', 'audio/words/energy.mp3'),
('future', '/ˈfjuːtʃər/', '未来', 'PRIMARY', 6, 'TIME', 2, 'The future is bright.', '未来是光明的。', 'images/words/future.jpg', 'audio/words/future.mp3'),
('technology', '/tekˈnɒlədʒi/', '技术', 'PRIMARY', 6, 'TOPIC', 3, 'Technology helps us.', '技术帮助我们。', 'images/words/technology.jpg', 'audio/words/technology.mp3'),
('internet', '/ˈɪntənet/', '互联网', 'PRIMARY', 6, 'TECHNOLOGY', 2, 'I use the internet.', '我使用互联网。', 'images/words/internet.jpg', 'audio/words/internet.mp3'),
('information', '/ˌɪnfəˈmeɪʃn/', '信息', 'PRIMARY', 6, 'TOPIC', 3, 'I need information.', '我需要信息。', 'images/words/information.jpg', 'audio/words/information.mp3'),
('knowledge', '/ˈnɒlɪdʒ/', '知识', 'PRIMARY', 6, 'TOPIC', 3, 'Knowledge is power.', '知识就是力量。', 'images/words/knowledge.jpg', 'audio/words/knowledge.mp3'),
('education', '/ˌedʒuˈkeɪʃn/', '教育', 'PRIMARY', 6, 'TOPIC', 3, 'Education is important.', '教育很重要。', 'images/words/education.jpg', 'audio/words/education.mp3'),
('culture', '/ˈkʌltʃər/', '文化', 'PRIMARY', 6, 'TOPIC', 3, 'Chinese culture is rich.', '中国文化很丰富。', 'images/words/culture.jpg', 'audio/words/culture.mp3'),
('history', '/ˈhɪstəri/', '历史', 'PRIMARY', 6, 'SUBJECT', 2, 'I like history.', '我喜欢历史。', 'images/words/history.jpg', 'audio/words/history.mp3'),
('geography', '/dʒiˈɒɡrəfi/', '地理', 'PRIMARY', 6, 'SUBJECT', 2, 'Geography is interesting.', '地理很有趣。', 'images/words/geography.jpg', 'audio/words/geography.mp3'),
('population', '/ˌpɒpjuˈleɪʃn/', '人口', 'PRIMARY', 6, 'TOPIC', 3, 'The population is growing.', '人口在增长。', 'images/words/population.jpg', 'audio/words/population.mp3'),
('country', '/ˈkʌntri/', '国家', 'PRIMARY', 6, 'PLACE', 1, 'China is a big country.', '中国是一个大国。', 'images/words/country.jpg', 'audio/words/country.mp3'),
('language', '/ˈlæŋɡwɪdʒ/', '语言', 'PRIMARY', 6, 'TOPIC', 2, 'English is a language.', '英语是一种语言。', 'images/words/language.jpg', 'audio/words/language.mp3'),
('experience', '/ɪkˈspɪəriəns/', '经验', 'PRIMARY', 6, 'TOPIC', 3, 'I have experience.', '我有经验。', 'images/words/experience.jpg', 'audio/words/experience.mp3'),
('opportunity', '/ˌɒpəˈtjuːnəti/', '机会', 'PRIMARY', 6, 'TOPIC', 3, 'This is a good opportunity.', '这是一个好机会。', 'images/words/opportunity.jpg', 'audio/words/opportunity.mp3'),
('challenge', '/ˈtʃælɪndʒ/', '挑战', 'PRIMARY', 6, 'TOPIC', 2, 'I like challenges.', '我喜欢挑战。', 'images/words/challenge.jpg', 'audio/words/challenge.mp3'),
('success', '/səkˈses/', '成功', 'PRIMARY', 6, 'TOPIC', 2, 'Success comes from hard work.', '成功来自努力工作。', 'images/words/success.jpg', 'audio/words/success.mp3'),
('problem', '/ˈprɒbləm/', '问题', 'PRIMARY', 6, 'TOPIC', 1, 'I have a problem.', '我有一个问题。', 'images/words/problem.jpg', 'audio/words/problem.mp3'),
('solution', '/səˈluːʃn/', '解决方案', 'PRIMARY', 6, 'TOPIC', 3, 'We need a solution.', '我们需要一个解决方案。', 'images/words/solution.jpg', 'audio/words/solution.mp3'),
('decision', '/dɪˈsɪʒn/', '决定', 'PRIMARY', 6, 'TOPIC', 3, 'Make a decision.', '做一个决定。', 'images/words/decision.jpg', 'audio/words/decision.mp3'),
('example', '/ɪɡˈzɑːmpl/', '例子', 'PRIMARY', 6, 'TOPIC', 2, 'Give me an example.', '给我一个例子。', 'images/words/example.jpg', 'audio/words/example.mp3'),
('idea', '/aɪˈdɪə/', '想法', 'PRIMARY', 6, 'TOPIC', 1, 'I have an idea.', '我有一个想法。', 'images/words/idea.jpg', 'audio/words/idea.mp3'),
('opinion', '/əˈpɪnjən/', '观点', 'PRIMARY', 6, 'TOPIC', 2, 'What is your opinion?', '你的观点是什么？', 'images/words/opinion.jpg', 'audio/words/opinion.mp3'),
('question', '/ˈkwestʃən/', '问题', 'PRIMARY', 6, 'TOPIC', 1, 'Ask a question.', '问一个问题。', 'images/words/question.jpg', 'audio/words/question.mp3'),
('answer', '/ˈɑːnsər/', '答案', 'PRIMARY', 6, 'TOPIC', 1, 'Give me the answer.', '给我答案。', 'images/words/answer.jpg', 'audio/words/answer.mp3'),
('story', '/ˈstɔːri/', '故事', 'PRIMARY', 6, 'TOPIC', 1, 'Tell me a story.', '给我讲个故事。', 'images/words/story.jpg', 'audio/words/story.mp3')
ON CONFLICT (word) DO NOTHING;

-- 插入关卡配置（小学1-6年级）
INSERT INTO level_configs (level_number, stage, theme, title, description, level_type, difficulty, stamina_cost, pass_score, experience_reward, coin_reward, prerequisites) VALUES
-- 一年级关卡
(101, 'PRIMARY', '魔法宠物岛', '宠物见面会', '学习基础问候语，与魔法宠物打招呼', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[]::INTEGER[]),
(102, 'PRIMARY', '魔法宠物岛', '宠物名字', '学习询问和介绍名字', 'GRAMMAR', 1, 5, 60.00, 10, 5, ARRAY[101]),
(103, 'PRIMARY', '魔法宠物岛', '宠物颜色', '学习颜色词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[102]),
(104, 'PRIMARY', '魔法宠物岛', '宠物数字', '学习数字1-10', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[103]),
(105, 'PRIMARY', '魔法宠物岛', '宠物餐厅', '学习点餐用语', 'SPEAKING', 2, 8, 60.00, 20, 10, ARRAY[104]),

-- 二年级关卡
(201, 'PRIMARY', '奇幻森林', '森林学校', '学习学校相关词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[105]),
(202, 'PRIMARY', '奇幻森林', '我的家庭', '学习家庭成员词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[201]),
(203, 'PRIMARY', '奇幻森林', '森林运动会', '学习运动相关词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[202]),
(204, 'PRIMARY', '奇幻森林', '时间魔法', '学习时间表达', 'GRAMMAR', 2, 8, 60.00, 20, 10, ARRAY[203]),
(205, 'PRIMARY', '奇幻森林', '森林派对', '学习日常对话', 'SPEAKING', 2, 8, 60.00, 20, 10, ARRAY[204]),

-- 三年级关卡
(301, 'PRIMARY', '动物王国', '动物朋友', '学习动物词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[205]),
(302, 'PRIMARY', '动物王国', '自然奇观', '学习自然词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[301]),
(303, 'PRIMARY', '动物王国', '四季变换', '学习季节词汇', 'VOCABULARY', 2, 8, 60.00, 20, 10, ARRAY[302]),
(304, 'PRIMARY', '动物王国', '动物对话', '学习动物相关对话', 'SPEAKING', 2, 8, 60.00, 20, 10, ARRAY[303]),
(305, 'PRIMARY', '动物王国', '王国挑战', '综合练习', 'MIXED', 3, 10, 70.00, 30, 15, ARRAY[304]),

-- 四年级关卡
(401, 'PRIMARY', '知识城堡', '学校科目', '学习学科词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[305]),
(402, 'PRIMARY', '知识城堡', '运动天地', '学习运动词汇', 'VOCABULARY', 1, 5, 60.00, 10, 5, ARRAY[401]),
(403, 'PRIMARY', '知识城堡', '科技世界', '学习科技词汇', 'VOCABULARY', 2, 8, 60.00, 20, 10, ARRAY[402]),
(404, 'PRIMARY', '知识城堡', '日常生活', '学习日常对话', 'SPEAKING', 2, 8, 60.00, 20, 10, ARRAY[403]),
(405, 'PRIMARY', '知识城堡', '城堡挑战', '综合练习', 'MIXED', 3, 10, 70.00, 30, 15, ARRAY[404]),

-- 五年级关卡
(501, 'PRIMARY', '梦想城市', '职业探索', '学习职业词汇', 'VOCABULARY', 2, 8, 60.00, 20, 10, ARRAY[405]),
(502, 'PRIMARY', '梦想城市', '城市生活', '学习城市生活词汇', 'VOCABULARY', 2, 8, 60.00, 20, 10, ARRAY[501]),
(503, 'PRIMARY', '梦想城市', '旅行计划', '学习旅行相关词汇', 'VOCABULARY', 2, 8, 60.00, 20, 10, ARRAY[502]),
(504, 'PRIMARY', '梦想城市', '城市对话', '学习城市生活对话', 'SPEAKING', 3, 10, 70.00, 30, 15, ARRAY[503]),
(505, 'PRIMARY', '梦想城市', '城市挑战', '综合练习', 'MIXED', 3, 10, 70.00, 30, 15, ARRAY[504]),

-- 六年级关卡
(601, 'PRIMARY', '未来世界', '环境守护', '学习环境词汇', 'VOCABULARY', 3, 10, 70.00, 30, 15, ARRAY[505]),
(602, 'PRIMARY', '未来世界', '科技前沿', '学习科技词汇', 'VOCABULARY', 3, 10, 70.00, 30, 15, ARRAY[601]),
(603, 'PRIMARY', '未来世界', '文化之旅', '学习文化词汇', 'VOCABULARY', 3, 10, 70.00, 30, 15, ARRAY[602]),
(604, 'PRIMARY', '未来世界', '未来对话', '学习未来话题对话', 'SPEAKING', 3, 10, 70.00, 30, 15, ARRAY[603]),
(605, 'PRIMARY', '未来世界', '终极挑战', '小学毕业挑战', 'MIXED', 4, 15, 80.00, 50, 25, ARRAY[604])
ON CONFLICT (level_number) DO NOTHING;
