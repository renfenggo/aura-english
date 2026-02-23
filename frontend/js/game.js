// 游戏核心逻辑
class Game {
    constructor() {
        this.currentScreen = 'loading';
        this.user = null;
        this.currentGrade = 1;
        this.currentWorld = 1;
        this.currentLevel = 1;
        this.gameMode = 'vocabulary';
        this.score = 0;
        this.combo = 0;
        this.maxCombo = 0;
        this.correctCount = 0;
        this.wrongCount = 0;
        this.currentQuestion = 0;
        this.totalQuestions = 10;
        this.timeLeft = 30;
        this.timer = null;
        this.questions = [];
        this.settings = {
            sound: true,
            music: true,
            volume: 80,
            autoAudio: true
        };
        this.items = {
            hint: 3,
            skip: 2,
            time: 2
        };
        
        this.init();
    }
    
    init() {
        this.loadSettings();
        this.showLoadingScreen();
        setTimeout(() => {
            this.showLoginScreen();
        }, 2000);
    }
    
    // 屏幕切换
    showScreen(screenId) {
        document.querySelectorAll('.screen').forEach(screen => {
            screen.classList.remove('active');
        });
        document.getElementById(screenId).classList.add('active');
        this.currentScreen = screenId;
    }
    
    showLoadingScreen() {
        this.showScreen('loading-screen');
    }
    
    showLoginScreen() {
        this.showScreen('login-screen');
    }
    
    showMainScreen() {
        this.showScreen('main-screen');
        this.updateUserInfo();
    }
    
    // 用户相关
    login() {
        const username = document.getElementById('username').value;
        const password = document.getElementById('password').value;
        
        if (!username || !password) {
            alert('请输入用户名和密码');
            return;
        }
        
        // 模拟登录
        this.user = {
            id: 1,
            username: username,
            level: 1,
            experience: 0,
            stamina: 100,
            coins: 0,
            diamonds: 0,
            totalWords: 0,
            masteredWords: 0,
            reviewWords: 0
        };
        
        this.playSound('button');
        this.showMainScreen();
    }
    
    showRegister() {
        alert('注册功能开发中...');
    }
    
    selectGrade(grade) {
        this.currentGrade = grade;
        document.querySelectorAll('.grade-btn').forEach(btn => {
            btn.classList.remove('active');
        });
        event.target.classList.add('active');
    }
    
    updateUserInfo() {
        if (!this.user) return;
        
        document.getElementById('username-display').textContent = this.user.username;
        document.getElementById('user-level').textContent = `Lv.${this.user.level}`;
        document.getElementById('stamina').textContent = this.user.stamina;
        document.getElementById('coins').textContent = this.user.coins;
        document.getElementById('diamonds').textContent = this.user.diamonds;
        
        const expProgress = (this.user.experience % 100);
        document.getElementById('exp-progress').style.width = `${expProgress}%`;
        document.getElementById('exp-text').textContent = `${this.user.experience} / ${this.user.level * 100}`;
        
        document.getElementById('total-words').textContent = this.user.totalWords;
        document.getElementById('mastered-words').textContent = this.user.masteredWords;
        document.getElementById('review-words').textContent = this.user.reviewWords;
    }
    
    // 游戏模式
    startQuickGame(mode) {
        this.gameMode = mode;
        this.currentLevel = 1;
        this.startGame();
    }
    
    startGame() {
        this.score = 0;
        this.combo = 0;
        this.maxCombo = 0;
        this.correctCount = 0;
        this.wrongCount = 0;
        this.currentQuestion = 0;
        
        // 生成题目
        this.generateQuestions();
        
        // 显示游戏界面
        this.showScreen('game-screen');
        
        // 开始第一题
        this.showQuestion();
        
        // 开始计时
        this.startTimer();
        
        this.playSound('button');
    }
    
    generateQuestions() {
        this.questions = [];
        const words = getRandomWords(this.currentGrade, this.totalQuestions);
        
        words.forEach((word, index) => {
            const question = {
                type: this.getQuestionType(),
                word: word,
                options: this.generateOptions(word)
            };
            this.questions.push(question);
        });
    }
    
    getQuestionType() {
        const types = ['choice', 'spelling', 'listening'];
        const random = Math.random();
        
        if (random < 0.6) return 'choice';
        if (random < 0.8) return 'spelling';
        return 'listening';
    }
    
    generateOptions(correctWord) {
        const options = [correctWord.meaning];
        const allWords = getVocabularyByGrade(this.currentGrade);
        const otherWords = allWords.filter(w => w.word !== correctWord.word);
        
        // 随机选择3个错误选项
        const shuffled = otherWords.sort(() => Math.random() - 0.5);
        for (let i = 0; i < 3 && i < shuffled.length; i++) {
            options.push(shuffled[i].meaning);
        }
        
        // 打乱选项顺序
        return options.sort(() => Math.random() - 0.5);
    }
    
    showQuestion() {
        if (this.currentQuestion >= this.questions.length) {
            this.endGame();
            return;
        }
        
        const question = this.questions[this.currentQuestion];
        const word = question.word;
        
        // 更新进度
        document.getElementById('question-progress').textContent = 
            `${this.currentQuestion + 1} / ${this.totalQuestions}`;
        document.getElementById('current-score').textContent = this.score;
        
        // 显示单词
        document.getElementById('word-text').textContent = word.word;
        document.getElementById('word-phonetic').textContent = word.phonetic;
        
        // 根据题型显示不同的答题区域
        this.showQuestionByType(question);
        
        // 自动播放音频
        if (this.settings.autoAudio) {
            this.playWordAudio();
        }
        
        // 更新宠物对话
        this.updatePetSpeech();
    }
    
    showQuestionByType(question) {
        const choiceOptions = document.getElementById('choice-options');
        const spellingInput = document.getElementById('spelling-input');
        const listeningArea = document.getElementById('listening-area');
        
        // 隐藏所有答题区域
        choiceOptions.style.display = 'none';
        spellingInput.style.display = 'none';
        listeningArea.style.display = 'none';
        
        switch (question.type) {
            case 'choice':
                choiceOptions.style.display = 'grid';
                this.showChoiceQuestion(question);
                break;
            case 'spelling':
                spellingInput.style.display = 'flex';
                this.showSpellingQuestion(question);
                break;
            case 'listening':
                listeningArea.style.display = 'block';
                this.showListeningQuestion(question);
                break;
        }
    }
    
    showChoiceQuestion(question) {
        const optionsContainer = document.getElementById('choice-options');
        optionsContainer.innerHTML = '';
        
        question.options.forEach((option, index) => {
            const button = document.createElement('button');
            button.className = 'choice-btn';
            button.textContent = option;
            button.onclick = () => this.selectAnswer(index);
            optionsContainer.appendChild(button);
        });
    }
    
    showSpellingQuestion(question) {
        const input = document.getElementById('spelling-answer');
        input.value = '';
        input.focus();
        
        // 显示中文提示
        document.getElementById('word-text').textContent = question.word.meaning;
        document.getElementById('word-phonetic').textContent = '请拼写单词';
    }
    
    showListeningQuestion(question) {
        // 只播放音频，不显示文字
        document.getElementById('word-text').textContent = '🎧';
        document.getElementById('word-phonetic').textContent = '听音选词';
        
        const optionsContainer = document.getElementById('listening-options');
        optionsContainer.innerHTML = '';
        
        question.options.forEach((option, index) => {
            const button = document.createElement('button');
            button.className = 'choice-btn';
            button.textContent = option;
            button.onclick = () => this.selectAnswer(index);
            optionsContainer.appendChild(button);
        });
    }
    
    selectAnswer(index) {
        const question = this.questions[this.currentQuestion];
        const correctAnswer = question.word.meaning;
        const selectedAnswer = question.options[index];
        
        const isCorrect = selectedAnswer === correctAnswer;
        
        // 显示反馈
        this.showFeedback(isCorrect, question.word);
        
        // 更新分数
        if (isCorrect) {
            this.correctCount++;
            this.combo++;
            this.maxCombo = Math.max(this.maxCombo, this.combo);
            this.score += 10 + this.combo * 2;
            this.playSound('correct');
        } else {
            this.wrongCount++;
            this.combo = 0;
            this.playSound('wrong');
        }
        
        // 更新连击显示
        this.updateComboDisplay();
        
        // 延迟后显示下一题
        setTimeout(() => {
            this.hideFeedback();
            this.currentQuestion++;
            this.showQuestion();
        }, 1500);
    }
    
    submitSpelling() {
        const input = document.getElementById('spelling-answer');
        const answer = input.value.trim().toLowerCase();
        const question = this.questions[this.currentQuestion];
        const correctAnswer = question.word.word.toLowerCase();
        
        const isCorrect = answer === correctAnswer;
        
        this.showFeedback(isCorrect, question.word);
        
        if (isCorrect) {
            this.correctCount++;
            this.combo++;
            this.maxCombo = Math.max(this.maxCombo, this.combo);
            this.score += 15 + this.combo * 3;
            this.playSound('correct');
        } else {
            this.wrongCount++;
            this.combo = 0;
            this.playSound('wrong');
        }
        
        this.updateComboDisplay();
        
        setTimeout(() => {
            this.hideFeedback();
            this.currentQuestion++;
            this.showQuestion();
        }, 1500);
    }
    
    showFeedback(isCorrect, word) {
        const feedbackArea = document.getElementById('feedback-area');
        const feedbackIcon = document.getElementById('feedback-icon');
        const feedbackText = document.getElementById('feedback-text');
        const feedbackDetail = document.getElementById('feedback-detail');
        
        feedbackArea.style.display = 'block';
        
        if (isCorrect) {
            feedbackIcon.textContent = '✓';
            feedbackIcon.style.color = '#10b981';
            feedbackText.textContent = '正确！';
            feedbackDetail.textContent = `${word.word} = ${word.meaning}`;
        } else {
            feedbackIcon.textContent = '✗';
            feedbackIcon.style.color = '#ef4444';
            feedbackText.textContent = '错误！';
            feedbackDetail.textContent = `正确答案: ${word.word} = ${word.meaning}`;
        }
    }
    
    hideFeedback() {
        document.getElementById('feedback-area').style.display = 'none';
    }
    
    updateComboDisplay() {
        const comboDisplay = document.getElementById('combo-display');
        const comboCount = document.getElementById('combo-count');
        
        if (this.combo > 1) {
            comboDisplay.style.display = 'flex';
            comboCount.textContent = this.combo;
        } else {
            comboDisplay.style.display = 'none';
        }
    }
    
    updatePetSpeech() {
        const speeches = [
            '加油！你可以的！',
            '这个单词很简单！',
            '相信自己！',
            '继续努力！',
            '你真棒！',
            '不要放弃！'
        ];
        
        const speech = speeches[Math.floor(Math.random() * speeches.length)];
        document.getElementById('pet-speech').textContent = speech;
    }
    
    // 计时器
    startTimer() {
        this.timeLeft = 30;
        this.updateTimerDisplay();
        
        this.timer = setInterval(() => {
            this.timeLeft--;
            this.updateTimerDisplay();
            
            if (this.timeLeft <= 0) {
                this.timeUp();
            }
        }, 1000);
    }
    
    updateTimerDisplay() {
        document.getElementById('timer').textContent = this.timeLeft;
    }
    
    timeUp() {
        this.stopTimer();
        this.wrongCount++;
        this.combo = 0;
        this.playSound('wrong');
        
        setTimeout(() => {
            this.currentQuestion++;
            this.showQuestion();
            this.startTimer();
        }, 1500);
    }
    
    stopTimer() {
        if (this.timer) {
            clearInterval(this.timer);
            this.timer = null;
        }
    }
    
    // 游戏结束
    endGame() {
        this.stopTimer();
        this.playSound('level-complete');
        
        // 计算星星
        const accuracy = (this.correctCount / this.totalQuestions) * 100;
        const stars = this.calculateStars(accuracy);
        
        // 更新完成界面
        document.getElementById('final-score').textContent = this.score;
        document.getElementById('accuracy').textContent = `${accuracy.toFixed(0)}%`;
        document.getElementById('max-combo').textContent = this.maxCombo;
        
        // 显示星星
        for (let i = 1; i <= 3; i++) {
            const star = document.getElementById(`star${i}`);
            star.classList.remove('active');
            if (i <= stars) {
                setTimeout(() => {
                    star.classList.add('active');
                }, i * 300);
            }
        }
        
        // 更新用户数据
        this.user.experience += Math.floor(this.score / 10);
        this.user.coins += this.score;
        this.user.totalWords += this.correctCount;
        this.user.masteredWords += this.correctCount;
        
        // 显示完成界面
        this.showScreen('level-complete-screen');
    }
    
    calculateStars(accuracy) {
        if (accuracy >= 90) return 3;
        if (accuracy >= 70) return 2;
        if (accuracy >= 60) return 1;
        return 0;
    }
    
    // 道具使用
    useItem(itemType) {
        if (this.items[itemType] <= 0) {
            alert('道具不足！');
            return;
        }
        
        this.items[itemType]--;
        document.getElementById(`${itemType}-count`).textContent = this.items[itemType];
        
        switch (itemType) {
            case 'hint':
                this.showHint();
                break;
            case 'skip':
                this.skipQuestion();
                break;
            case 'time':
                this.addTime();
                break;
        }
        
        this.playSound('button');
    }
    
    showHint() {
        const question = this.questions[this.currentQuestion];
        alert(`提示: ${question.word.meaning}`);
    }
    
    skipQuestion() {
        this.currentQuestion++;
        this.showQuestion();
    }
    
    addTime() {
        this.timeLeft += 10;
        this.updateTimerDisplay();
    }
    
    // 音频播放
    playWordAudio() {
        // 模拟播放音频
        console.log('Playing audio for word');
        // 实际项目中这里会播放真实的音频文件
    }
    
    playSound(soundType) {
        if (!this.settings.sound) return;
        
        const sound = document.getElementById(`${soundType}-sound`);
        if (sound) {
            sound.volume = this.settings.volume / 100;
            sound.play().catch(e => console.log('Audio play failed:', e));
        }
    }
    
    // 设置
    loadSettings() {
        const saved = localStorage.getItem('gameSettings');
        if (saved) {
            this.settings = JSON.parse(saved);
        }
    }
    
    saveSettings() {
        localStorage.setItem('gameSettings', JSON.stringify(this.settings));
    }
    
    // 模态框
    showSettings() {
        document.getElementById('settings-modal').classList.add('active');
        document.getElementById('sound-toggle').checked = this.settings.sound;
        document.getElementById('music-toggle').checked = this.settings.music;
        document.getElementById('volume-slider').value = this.settings.volume;
        document.getElementById('auto-audio').checked = this.settings.autoAudio;
    }
    
    showAchievements() {
        document.getElementById('achievements-modal').classList.add('active');
        this.loadAchievements();
    }
    
    showLeaderboard() {
        document.getElementById('leaderboard-modal').classList.add('active');
        this.loadLeaderboard();
    }
    
    showVocabularyBook() {
        document.getElementById('vocabulary-modal').classList.add('active');
        this.loadVocabulary();
    }
    
    showPetShop() {
        document.getElementById('pet-shop-modal').classList.add('active');
        this.loadPets();
    }
    
    closeModal(modalId) {
        document.getElementById(modalId).classList.remove('active');
        
        // 保存设置
        if (modalId === 'settings-modal') {
            this.settings.sound = document.getElementById('sound-toggle').checked;
            this.settings.music = document.getElementById('music-toggle').checked;
            this.settings.volume = document.getElementById('volume-slider').value;
            this.settings.autoAudio = document.getElementById('auto-audio').checked;
            this.saveSettings();
        }
    }
    
    // 加载数据
    loadAchievements() {
        const grid = document.getElementById('achievements-grid');
        grid.innerHTML = '';
        
        const achievements = [
            { icon: '🏆', name: '初出茅庐', desc: '完成第一关', unlocked: true },
            { icon: '⭐', name: '三星达人', desc: '获得10个三星', unlocked: true },
            { icon: '📚', name: '词汇大师', desc: '学习100个单词', unlocked: false },
            { icon: '🔥', name: '连击王者', desc: '连续正确20题', unlocked: false },
            { icon: '💎', name: '钻石收藏家', desc: '获得100钻石', unlocked: false },
            { icon: '🐱', name: '宠物达人', desc: '拥有5只宠物', unlocked: false }
        ];
        
        achievements.forEach(achievement => {
            const item = document.createElement('div');
            item.className = `achievement-item ${achievement.unlocked ? '' : 'locked'}`;
            item.innerHTML = `
                <div class="achievement-icon">${achievement.icon}</div>
                <div class="achievement-name">${achievement.name}</div>
                <div class="achievement-desc">${achievement.desc}</div>
            `;
            grid.appendChild(item);
        });
    }
    
    loadLeaderboard() {
        const list = document.getElementById('leaderboard-list');
        list.innerHTML = '';
        
        const players = [
            { rank: 1, name: '小明', score: 9999 },
            { rank: 2, name: '小红', score: 8888 },
            { rank: 3, name: '小刚', score: 7777 },
            { rank: 4, name: '我', score: 6666, isCurrentUser: true },
            { rank: 5, name: '小李', score: 5555 }
        ];
        
        players.forEach(player => {
            const item = document.createElement('div');
            item.className = `leaderboard-item ${player.isCurrentUser ? 'current-user' : ''}`;
            item.innerHTML = `
                <div class="rank-number">${player.rank}</div>
                <div class="user-name">${player.name}</div>
                <div class="user-score">${player.score}</div>
            `;
            list.appendChild(item);
        });
    }
    
    loadVocabulary() {
        const list = document.getElementById('vocabulary-list');
        list.innerHTML = '';
        
        const words = getRandomWords(this.currentGrade, 10);
        
        words.forEach(word => {
            const item = document.createElement('div');
            item.className = 'vocabulary-item';
            item.innerHTML = `
                <div class="word-info">
                    <div class="word-text-small">${word.word}</div>
                    <div class="word-meaning">${word.phonetic} ${word.meaning}</div>
                </div>
                <div class="word-status mastered">已掌握</div>
            `;
            list.appendChild(item);
        });
    }
    
    loadPets() {
        const grid = document.getElementById('pet-grid');
        grid.innerHTML = '';
        
        const pets = [
            { icon: '🐱', name: '小猫咪', price: 0, owned: true },
            { icon: '🐶', name: '小狗狗', price: 100, owned: false },
            { icon: '🐰', name: '小兔子', price: 200, owned: false },
            { icon: '🐹', name: '小仓鼠', price: 300, owned: false },
            { icon: '🦊', name: '小狐狸', price: 500, owned: false },
            { icon: '🐼', name: '大熊猫', price: 1000, owned: false }
        ];
        
        pets.forEach(pet => {
            const item = document.createElement('div');
            item.className = `pet-item ${pet.owned ? 'owned' : ''}`;
            item.innerHTML = `
                <div class="pet-item-icon">${pet.icon}</div>
                <div class="pet-item-name">${pet.name}</div>
                <div class="pet-item-price">${pet.owned ? '已拥有' : `${pet.price} 💎`}</div>
            `;
            grid.appendChild(item);
        });
    }
    
    // 游戏控制
    pauseGame() {
        this.stopTimer();
        document.getElementById('pause-modal').classList.add('active');
    }
    
    resumeGame() {
        document.getElementById('pause-modal').classList.remove('active');
        this.startTimer();
    }
    
    restartGame() {
        document.getElementById('pause-modal').classList.remove('active');
        this.startGame();
    }
    
    quitGame() {
        document.getElementById('pause-modal').classList.remove('active');
        this.showMainScreen();
    }
    
    nextLevel() {
        this.currentLevel++;
        this.startGame();
    }
    
    retryLevel() {
        this.startGame();
    }
    
    backToLevelSelect() {
        this.showMainScreen();
    }
    
    goBack() {
        this.showMainScreen();
    }
    
    switchLeaderboard(type) {
        document.querySelectorAll('.tab-btn').forEach(btn => {
            btn.classList.remove('active');
        });
        event.target.classList.add('active');
        this.loadLeaderboard();
    }
    
    filterVocabulary(filter) {
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.classList.remove('active');
        });
        event.target.classList.add('active');
        this.loadVocabulary();
    }
}

// 创建游戏实例
const game = new Game();

// 全局函数
function login() {
    game.login();
}

function showRegister() {
    game.showRegister();
}

function selectGrade(grade) {
    game.selectGrade(grade);
}

function startQuickGame(mode) {
    game.startQuickGame(mode);
}

function selectAnswer(index) {
    game.selectAnswer(index);
}

function submitSpelling() {
    game.submitSpelling();
}

function playWordAudio() {
    game.playWordAudio();
}

function useItem(itemType) {
    game.useItem(itemType);
}

function pauseGame() {
    game.pauseGame();
}

function resumeGame() {
    game.resumeGame();
}

function restartGame() {
    game.restartGame();
}

function quitGame() {
    game.quitGame();
}

function nextLevel() {
    game.nextLevel();
}

function retryLevel() {
    game.retryLevel();
}

function backToLevelSelect() {
    game.backToLevelSelect();
}

function goBack() {
    game.goBack();
}

function showSettings() {
    game.showSettings();
}

function showAchievements() {
    game.showAchievements();
}

function showLeaderboard() {
    game.showLeaderboard();
}

function showVocabularyBook() {
    game.showVocabularyBook();
}

function showPetShop() {
    game.showPetShop();
}

function closeModal(modalId) {
    game.closeModal(modalId);
}

function switchLeaderboard(type) {
    game.switchLeaderboard(type);
}

function filterVocabulary(filter) {
    game.filterVocabulary(filter);
}

// 键盘事件
document.addEventListener('keydown', (e) => {
    if (game.currentScreen === 'game-screen') {
        if (e.key === 'Enter') {
            submitSpelling();
        }
    }
});
