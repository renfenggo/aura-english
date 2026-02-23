// WebSocket服务类 - 处理实时通信
class WebSocketService {
    constructor() {
        this.ws = null;
        this.connected = false;
        this.reconnectAttempts = 0;
        this.maxReconnectAttempts = 5;
        this.reconnectDelay = 3000;
        this.messageQueue = [];
        this.eventHandlers = {};
        this.heartbeatInterval = null;
    }
    
    // 连接WebSocket
    connect(token) {
        return new Promise((resolve, reject) => {
            try {
                const wsURL = `ws://localhost:8080/ws?token=${token}`;
                this.ws = new WebSocket(wsURL);
                
                this.ws.onopen = () => {
                    console.log('WebSocket连接成功');
                    this.connected = true;
                    this.reconnectAttempts = 0;
                    this.startHeartbeat();
                    this.flushMessageQueue();
                    this.emit('connected');
                    resolve();
                };
                
                this.ws.onmessage = (event) => {
                    try {
                        const message = JSON.parse(event.data);
                        this.handleMessage(message);
                    } catch (error) {
                        console.error('解析WebSocket消息失败:', error);
                    }
                };
                
                this.ws.onerror = (error) => {
                    console.error('WebSocket错误:', error);
                    this.emit('error', error);
                    reject(error);
                };
                
                this.ws.onclose = () => {
                    console.log('WebSocket连接关闭');
                    this.connected = false;
                    this.stopHeartbeat();
                    this.emit('disconnected');
                    this.attemptReconnect();
                };
            } catch (error) {
                reject(error);
            }
        });
    }
    
    // 断开连接
    disconnect() {
        if (this.ws) {
            this.stopHeartbeat();
            this.ws.close();
            this.ws = null;
            this.connected = false;
        }
    }
    
    // 尝试重连
    attemptReconnect() {
        if (this.reconnectAttempts >= this.maxReconnectAttempts) {
            console.log('达到最大重连次数，停止重连');
            this.emit('reconnect_failed');
            return;
        }
        
        this.reconnectAttempts++;
        console.log(`尝试重连 (${this.reconnectAttempts}/${this.maxReconnectAttempts})...`);
        
        setTimeout(() => {
            const token = localStorage.getItem('authToken');
            if (token) {
                this.connect(token).catch(error => {
                    console.error('重连失败:', error);
                });
            }
        }, this.reconnectDelay * this.reconnectAttempts);
    }
    
    // 开始心跳
    startHeartbeat() {
        this.heartbeatInterval = setInterval(() => {
            if (this.connected) {
                this.send('heartbeat', { timestamp: Date.now() });
            }
        }, 30000);
    }
    
    // 停止心跳
    stopHeartbeat() {
        if (this.heartbeatInterval) {
            clearInterval(this.heartbeatInterval);
            this.heartbeatInterval = null;
        }
    }
    
    // 发送消息
    send(type, data) {
        const message = {
            type,
            data,
            timestamp: Date.now()
        };
        
        if (this.connected) {
            this.ws.send(JSON.stringify(message));
        } else {
            this.messageQueue.push(message);
        }
    }
    
    // 刷新消息队列
    flushMessageQueue() {
        while (this.messageQueue.length > 0) {
            const message = this.messageQueue.shift();
            this.ws.send(JSON.stringify(message));
        }
    }
    
    // 处理接收到的消息
    handleMessage(message) {
        const { type, data } = message;
        
        switch (type) {
            case 'dialog_message':
                this.emit('dialog_message', data);
                break;
            case 'dialog_end':
                this.emit('dialog_end', data);
                break;
            case 'speech_result':
                this.emit('speech_result', data);
                break;
            case 'essay_result':
                this.emit('essay_result', data);
                break;
            case 'achievement_unlocked':
                this.emit('achievement_unlocked', data);
                break;
            case 'friend_request':
                this.emit('friend_request', data);
                break;
            case 'friend_online':
                this.emit('friend_online', data);
                break;
            case 'friend_offline':
                this.emit('friend_offline', data);
                break;
            case 'leaderboard_update':
                this.emit('leaderboard_update', data);
                break;
            case 'heartbeat_ack':
                break;
            default:
                console.log('未知的消息类型:', type);
        }
    }
    
    // 注册事件处理器
    on(event, handler) {
        if (!this.eventHandlers[event]) {
            this.eventHandlers[event] = [];
        }
        this.eventHandlers[event].push(handler);
    }
    
    // 移除事件处理器
    off(event, handler) {
        if (this.eventHandlers[event]) {
            this.eventHandlers[event] = this.eventHandlers[event].filter(h => h !== handler);
        }
    }
    
    // 触发事件
    emit(event, data) {
        if (this.eventHandlers[event]) {
            this.eventHandlers[event].forEach(handler => {
                try {
                    handler(data);
                } catch (error) {
                    console.error(`事件处理器错误 [${event}]:`, error);
                }
            });
        }
    }
    
    // AI对话相关方法
    
    // 开始AI对话
    startDialog(sceneId) {
        this.send('start_dialog', { sceneId });
    }
    
    // 发送对话消息
    sendDialogMessage(sessionId, message) {
        this.send('dialog_message', { sessionId, message });
    }
    
    // 结束AI对话
    endDialog(sessionId) {
        this.send('end_dialog', { sessionId });
    }
    
    // 语音评测相关方法
    
    // 开始语音评测
    startSpeechEvaluation(text) {
        this.send('start_speech', { text });
    }
    
    // 发送音频数据
    sendAudioData(audioData) {
        this.send('audio_data', { audioData });
    }
    
    // 结束语音评测
    endSpeechEvaluation() {
        this.send('end_speech', {});
    }
    
    // 作文批改相关方法
    
    // 提交作文
    submitEssay(topic, essay) {
        this.send('submit_essay', { topic, essay });
    }
    
    // 游戏相关方法
    
    // 开始游戏会话
    startGameSession(levelId) {
        this.send('start_game', { levelId });
    }
    
    // 更新游戏进度
    updateGameProgress(sessionId, progress) {
        this.send('game_progress', { sessionId, progress });
    }
    
    // 结束游戏会话
    endGameSession(sessionId, result) {
        this.send('end_game', { sessionId, result });
    }
    
    // 好友相关方法
    
    // 发送好友请求
    sendFriendRequest(userId, friendId) {
        this.send('friend_request', { userId, friendId });
    }
    
    // 接受好友请求
    acceptFriendRequest(friendshipId) {
        this.send('accept_friend', { friendshipId });
    }
    
    // 拒绝好友请求
    rejectFriendRequest(friendshipId) {
        this.send('reject_friend', { friendshipId });
    }
    
    // 聊天相关方法
    
    // 发送聊天消息
    sendChatMessage(toUserId, message) {
        this.send('chat_message', { toUserId, message });
    }
    
    // 标记消息已读
    markMessageRead(messageId) {
        this.send('message_read', { messageId });
    }
}

// 创建WebSocket服务实例
const wsService = new WebSocketService();

// 导出WebSocket服务
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { WebSocketService, wsService };
}
