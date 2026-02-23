// API服务类 - 处理与后端的通信
class ApiService {
    constructor() {
        this.baseURL = 'http://localhost:8080/api';
        this.token = localStorage.getItem('authToken');
    }
    
    // 设置认证令牌
    setToken(token) {
        this.token = token;
        localStorage.setItem('authToken', token);
    }
    
    // 获取认证令牌
    getToken() {
        return this.token;
    }
    
    // 清除认证令牌
    clearToken() {
        this.token = null;
        localStorage.removeItem('authToken');
    }
    
    // 通用请求方法
    async request(endpoint, options = {}) {
        const url = `${this.baseURL}${endpoint}`;
        
        const headers = {
            'Content-Type': 'application/json',
            ...options.headers
        };
        
        if (this.token) {
            headers['Authorization'] = `Bearer ${this.token}`;
        }
        
        try {
            const response = await fetch(url, {
                ...options,
                headers
            });
            
            const data = await response.json();
            
            if (!response.ok) {
                throw new Error(data.message || '请求失败');
            }
            
            return data;
        } catch (error) {
            console.error('API请求错误:', error);
            throw error;
        }
    }
    
    // GET请求
    async get(endpoint, params = {}) {
        const queryString = new URLSearchParams(params).toString();
        const url = queryString ? `${endpoint}?${queryString}` : endpoint;
        return this.request(url, { method: 'GET' });
    }
    
    // POST请求
    async post(endpoint, data = {}) {
        return this.request(endpoint, {
            method: 'POST',
            body: JSON.stringify(data)
        });
    }
    
    // PUT请求
    async put(endpoint, data = {}) {
        return this.request(endpoint, {
            method: 'PUT',
            body: JSON.stringify(data)
        });
    }
    
    // DELETE请求
    async delete(endpoint) {
        return this.request(endpoint, { method: 'DELETE' });
    }
    
    // 用户认证相关API
    
    // 用户登录
    async login(username, password) {
        const response = await this.post('/auth/login', { username, password });
        if (response.success && response.data.token) {
            this.setToken(response.data.token);
        }
        return response;
    }
    
    // 用户注册
    async register(userData) {
        return this.post('/auth/register', userData);
    }
    
    // 用户登出
    async logout() {
        try {
            await this.post('/auth/logout');
        } finally {
            this.clearToken();
        }
    }
    
    // 获取当前用户信息
    async getCurrentUser() {
        return this.get('/users/me');
    }
    
    // 更新用户信息
    async updateProfile(userData) {
        return this.put('/users/me', userData);
    }
    
    // 游戏相关API
    
    // 获取所有关卡
    async getAllLevels() {
        return this.get('/game/levels');
    }
    
    // 获取关卡详情
    async getLevelDetail(levelId) {
        return this.get(`/game/levels/${levelId}`);
    }
    
    // 获取指定学段的关卡
    async getLevelsByStage(stage) {
        return this.get(`/game/levels/stage/${stage}`);
    }
    
    // 获取指定年级的关卡
    async getLevelsByGrade(grade) {
        return this.get(`/game/levels/grade/${grade}`);
    }
    
    // 开始关卡
    async startLevel(levelId) {
        return this.post(`/game/levels/${levelId}/start`);
    }
    
    // 提交答案
    async submitAnswer(questionId, answer, sessionId, timeSpent) {
        return this.post(`/game/questions/${questionId}/answer`, {
            answer,
            sessionId,
            timeSpent
        });
    }
    
    // 完成关卡
    async completeLevel(levelId, data) {
        return this.post(`/game/levels/${levelId}/complete`, data);
    }
    
    // 获取用户进度
    async getUserProgress(userId) {
        return this.get(`/game/users/${userId}/progress`);
    }
    
    // 获取用户关卡记录
    async getUserRecords(userId) {
        return this.get(`/game/users/${userId}/records`);
    }
    
    // 获取用户特定关卡记录
    async getUserLevelRecord(userId, levelId) {
        return this.get(`/game/users/${userId}/records/${levelId}`);
    }
    
    // 单词相关API
    
    // 获取单词列表
    async getVocabulary(params = {}) {
        return this.get('/vocabulary', params);
    }
    
    // 获取指定年级的单词
    async getVocabularyByGrade(grade) {
        return this.get(`/vocabulary/grade/${grade}`);
    }
    
    // 获取用户单词本
    async getUserVocabularyBook(userId) {
        return this.get(`/vocabulary/users/${userId}/book`);
    }
    
    // 添加单词到单词本
    async addToVocabularyBook(wordId) {
        return this.post(`/vocabulary/book/${wordId}`);
    }
    
    // 更新单词掌握状态
    async updateWordStatus(wordId, status) {
        return this.put(`/vocabulary/book/${wordId}`, { status });
    }
    
    // AI对话相关API
    
    // 开始AI对话
    async startDialog(sceneId) {
        return this.post('/ai/dialog/start', { sceneId });
    }
    
    // 发送对话消息
    async sendMessage(sessionId, message) {
        return this.post('/ai/dialog/message', { sessionId, message });
    }
    
    // 结束AI对话
    async endDialog(sessionId) {
        return this.post(`/ai/dialog/end/${sessionId}`);
    }
    
    // 获取对话历史
    async getDialogHistory(sessionId) {
        return this.get(`/ai/dialog/history/${sessionId}`);
    }
    
    // 语音评测相关API
    
    // 提交语音评测
    async submitSpeechEvaluation(audioData, text) {
        const formData = new FormData();
        formData.append('audio', audioData);
        formData.append('text', text);
        
        return this.request('/ai/speech/evaluate', {
            method: 'POST',
            body: formData,
            headers: {} // 让浏览器自动设置Content-Type
        });
    }
    
    // 获取语音评测历史
    async getSpeechHistory(userId) {
        return this.get(`/ai/speech/history/${userId}`);
    }
    
    // 作文批改相关API
    
    // 提交作文批改
    async submitEssay(topic, essay) {
        return this.post('/ai/essay/evaluate', { topic, essay });
    }
    
    // 获取作文批改历史
    async getEssayHistory(userId) {
        return this.get(`/ai/essay/history/${userId}`);
    }
    
    // 排行榜相关API
    
    // 获取排行榜
    async getLeaderboard(type = 'level', limit = 10) {
        return this.get('/rank/leaderboard', { type, limit });
    }
    
    // 获取用户排名
    async getUserRank(userId) {
        return this.get(`/rank/user/${userId}`);
    }
    
    // 成就相关API
    
    // 获取所有成就
    async getAllAchievements() {
        return this.get('/achievements');
    }
    
    // 获取用户成就
    async getUserAchievements(userId) {
        return this.get(`/achievements/user/${userId}`);
    }
    
    // 检查成就
    async checkAchievements(userId) {
        return this.post(`/achievements/check/${userId}`);
    }
    
    // 好友相关API
    
    // 获取好友列表
    async getFriends(userId) {
        return this.get(`/friends/user/${userId}`);
    }
    
    // 添加好友
    async addFriend(friendId) {
        return this.post('/friends/add', { friendId });
    }
    
    // 接受好友请求
    async acceptFriend(friendshipId) {
        return this.post(`/friends/accept/${friendshipId}`);
    }
    
    // 拒绝好友请求
    async rejectFriend(friendshipId) {
        return this.post(`/friends/reject/${friendshipId}`);
    }
    
    // 删除好友
    async deleteFriend(friendId) {
        return this.delete(`/friends/${friendId}`);
    }
    
    // 搜索用户
    async searchUsers(keyword) {
        return this.get('/users/search', { keyword });
    }
}

// 创建API服务实例
const api = new ApiService();

// 导出API服务
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { ApiService, api };
}
