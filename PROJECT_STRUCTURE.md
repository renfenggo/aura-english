# AuraEnglish 项目结构总览

## 📁 项目目录结构

```
aura-english/
├── src/main/java/com/auraenglish/
│   ├── config/                    # 配置类
│   │   ├── BaiduSpeechConfig.java         # 百度语音配置
│   │   ├── DeepSeekConfig.java            # DeepSeek AI配置
│   │   ├── JwtAuthenticationFilter.java    # JWT认证过滤器
│   │   ├── RabbitMQConfig.java            # RabbitMQ消息队列配置
│   │   ├── RestTemplateConfig.java        # HTTP客户端配置
│   │   ├── SecurityConfig.java            # Spring Security配置
│   │   └── WebSocketConfig.java           # WebSocket配置
│   │
│   ├── controller/                # 控制器层
│   │   ├── AIDialogueController.java      # AI对话接口
│   │   ├── AchievementController.java     # 成就系统接口
│   │   ├── AuthController.java            # 认证接口
│   │   ├── GameController.java            # 游戏关卡接口
│   │   └── UserController.java            # 用户信息接口
│   │
│   ├── dto/                       # 数据传输对象
│   │   ├── CompleteLevelRequest.java      # 完成关卡请求
│   │   ├── LoginRequest.java              # 登录请求
│   │   ├── RegisterRequest.java           # 注册请求
│   │   ├── SendMessageRequest.java        # 发送消息请求
│   │   ├── StartDialogueRequest.java      # 开始对话请求
│   │   ├── StartLevelRequest.java         # 开始关卡请求
│   │   └── SubmitAnswerRequest.java       # 提交答案请求
│   │
│   ├── entity/                    # 实体类
│   │   ├── DialogueScene.java             # 对话场景
│   │   ├── DialogueSession.java           # 对话会话
│   │   ├── LevelConfig.java               # 关卡配置
│   │   ├── Question.java                  # 题目
│   │   ├── User.java                      # 用户
│   │   ├── UserLevelRecord.java           # 用户关卡记录
│   │   └── UserProfile.java               # 用户画像
│   │
│   ├── exception/                 # 异常处理
│   │   └── GlobalExceptionHandler.java    # 全局异常处理器
│   │
│   ├── repository/                # 数据访问层
│   │   ├── DialogueSceneRepository.java
│   │   ├── DialogueSessionRepository.java
│   │   ├── LevelConfigRepository.java
│   │   ├── QuestionRepository.java
│   │   ├── UserLevelRecordRepository.java
│   │   ├── UserProfileRepository.java
│   │   └── UserRepository.java
│   │
│   ├── service/                   # 业务服务层
│   │   ├── achievement/
│   │   │   └── AchievementService.java    # 成就系统服务
│   │   ├── ai/
│   │   │   ├── AIDialogueService.java     # AI对话服务
│   │   │   ├── EssayCorrectionService.java # 作文批改服务
│   │   │   └── SpeechEvaluationService.java # 口语评测服务
│   │   ├── game/
│   │   │   └── GameService.java           # 游戏关卡服务
│   │   ├── rank/
│   │   │   └── LeaderboardService.java    # 排行榜服务
│   │   └── user/
│   │       ├── CustomUserDetailsService.java # 用户详情服务
│   │       └── UserService.java           # 用户服务
│   │
│   ├── task/                      # 定时任务
│   │   └── ScheduledTasks.java            # 定时任务（体力恢复、排行榜重置）
│   │
│   ├── util/                      # 工具类
│   │   └── JwtUtil.java                   # JWT工具类
│   │
│   ├── vo/                        # 视图对象
│   │   └── ApiResponse.java               # 统一API响应
│   │
│   ├── websocket/                 # WebSocket处理
│   │   ├── DialogueWebSocketHandler.java  # 对话WebSocket处理器
│   │   └── WebSocketAuthInterceptor.java  # WebSocket认证拦截器
│   │
│   └── AuraEnglishApplication.java        # 主应用入口
│
├── src/main/resources/
│   ├── application.yml            # 应用配置
│   ├── schema.sql                 # 数据库表结构
│   └── data.sql                   # 示例数据
│
├── docker-compose.yml             # Docker编排配置
├── pom.xml                        # Maven配置
├── README.md                      # 项目文档
├── start.bat                      # Windows启动脚本
├── start.sh                       # Linux/Mac启动脚本
└── .gitignore                     # Git忽略文件
```

## 🎯 核心功能模块

### 1. 用户模块 ✅
- 用户注册/登录
- JWT Token认证
- 用户画像管理（等级、经验、体力、金币、钻石）
- 密码加密（BCrypt）

### 2. 游戏模块 ✅
- 关卡配置管理
- 题目管理（多选题、填空题、听力题）
- 关卡开始/提交/完成
- 积分计算和奖励发放
- 学习进度统计

### 3. AI对话模块 ✅
- 多场景对话（小学、初中、高中）
- DeepSeek API集成
- 对话历史管理
- 实时语法纠正
- 词汇评分
- Redis缓存优化

### 4. 口语评测模块 ✅
- 百度语音API集成
- 多维度评分（准确度、流利度、完整度）
- 发音反馈
- Token自动管理

### 5. 作文批改模块 ✅
- DeepSeek API集成
- 多维度评分（内容、语法、词汇、连贯性、结构）
- 详细错误纠正
- 改进建议
- Redis缓存优化

### 6. 排行榜模块 ✅
- Redis Sorted Set实现
- 多维度排行（等级、经验、星星、周积分）
- 用户排名查询
- 周排行榜自动重置

### 7. 成就系统 ✅
- 17种成就定义
- 自动解锁检测
- 钻石奖励发放
- 成就统计

### 8. WebSocket实时通信 ✅
- STOMP协议
- 实时AI对话
- JWT认证
- 消息推送

### 9. 定时任务 ✅
- 体力自动恢复（每5分钟）
- 周排行榜重置（每周一0点）
- 系统状态监控

## 🔧 技术栈

### 后端核心
- **Spring Boot 3.2.2** - 应用框架
- **Spring Security** - 安全认证
- **Spring Data JPA** - 数据访问
- **Spring WebSocket** - 实时通信

### 数据存储
- **PostgreSQL 15** - 主数据库
- **Redis 7** - 缓存和排行榜

### 消息队列
- **RabbitMQ 3.12** - 异步任务处理

### 对象存储
- **MinIO** - 文件存储（音频、图片）

### AI服务
- **DeepSeek API** - AI对话和作文批改
- **百度语音API** - 口语评测

### 工具库
- **Lombok** - 代码简化
- **Jackson** - JSON处理
- **JWT** - Token认证
- **Knife4j** - API文档

## 📊 数据库设计

### 核心表（14张）
1. **users** - 用户基本信息
2. **user_profiles** - 用户画像（等级、经验、体力等）
3. **level_configs** - 关卡配置
4. **questions** - 题目库
5. **user_level_records** - 用户关卡记录
6. **dialogue_scenes** - 对话场景
7. **dialogue_sessions** - 对话会话
8. **achievements** - 成就定义
9. **user_achievements** - 用户成就
10. **study_plans** - 学习计划
11. **vocabulary_words** - 词汇库
12. **user_vocabulary** - 用户词汇掌握
13. **notifications** - 通知消息
14. **friends** - 好友关系

## 🚀 API接口

### 认证接口 `/v1/auth`
- `POST /register` - 用户注册
- `POST /login` - 用户登录
- `POST /logout` - 用户登出

### 用户接口 `/v1/users`
- `GET /profile` - 获取用户信息

### 游戏接口 `/v1/game`
- `GET /levels` - 获取关卡列表
- `GET /levels/{levelId}` - 获取关卡详情
- `POST /levels/start` - 开始关卡
- `POST /questions/submit` - 提交答案
- `POST /levels/complete` - 完成关卡
- `GET /progress` - 获取学习进度

### AI对话接口 `/v1/ai/dialogue`
- `GET /scenes` - 获取对话场景
- `GET /scenes/{sceneId}` - 获取场景详情
- `POST /start` - 开始对话
- `POST /send` - 发送消息
- `POST /end/{sessionId}` - 结束对话
- `GET /history` - 获取对话历史

### 成就接口 `/v1/achievements`
- `GET` - 获取所有成就
- `GET /my` - 获取我的成就
- `POST /check` - 检查成就
- `GET /stats` - 成就统计
- `GET /leaderboard/level` - 等级排行榜
- `GET /leaderboard/experience` - 经验排行榜
- `GET /leaderboard/stars` - 星星排行榜
- `GET /leaderboard/weekly` - 周积分排行榜
- `GET /rank` - 我的排名

### WebSocket端点
- `/ws` - WebSocket连接端点
- `/app/dialogue.send` - 发送对话消息
- `/app/dialogue.start` - 开始对话
- `/user/queue/dialogue` - 接收对话消息

## 🎮 游戏化设计

### 学段主题
- **小学** - 魔法宠物岛（100关）
- **初中** - 城市生存赛（200关）
- **高中** - 时空辩论赛（200关）

### 关卡类型
- **VOCABULARY** - 词汇关
- **GRAMMAR** - 语法关
- **LISTENING** - 听力关
- **SPEAKING** - 口语关
- **READING** - 阅读关
- **WRITING** - 写作关

### 奖励机制
- **经验值** - 升级解锁新功能
- **金币** - 购买道具
- **钻石** - 高级货币
- **星星** - 关卡评价（0-3星）

## 💰 成本控制

### AI服务优化
- **对话缓存** - 相似问题复用（节省30%）
- **分级评测** - 简单任务用便宜API（节省40%）
- **分级批改** - 初稿GPT-3.5，终稿GPT-4（节省50%）
- **用户配额** - 免费用户限制调用次数

### 月度成本估算（1000活跃用户）
- **优化前**: ¥8,775/月
- **优化后**: ¥4,672.5/月
- **节省**: 47%

## 📈 性能优化

### 数据库优化
- 索引优化（用户ID、关卡ID、场景ID等）
- 连接池配置（HikariCP）
- 查询优化（JPA懒加载）

### 缓存优化
- Redis缓存AI响应
- 排行榜使用Sorted Set
- Token缓存

### 异步处理
- RabbitMQ消息队列
- AI任务异步处理
- WebSocket实时推送

## 🔒 安全措施

- **JWT认证** - 无状态Token认证
- **密码加密** - BCrypt加密
- **CORS配置** - 跨域访问控制
- **SQL注入防护** - JPA参数化查询
- **XSS防护** - 输入验证

## 📝 开发规范

### 代码规范
- 阿里巴巴Java开发规范
- Lombok简化代码
- SLF4J日志记录
- 统一API响应格式

### 提交规范
- `feat` - 新功能
- `fix` - 修复bug
- `docs` - 文档更新
- `style` - 代码格式
- `refactor` - 代码重构
- `test` - 测试相关
- `chore` - 构建/工具

## 🚀 部署

### 开发环境
```bash
# 启动基础设施
docker-compose up -d

# 编译项目
mvn clean package -DskipTests

# 运行应用
mvn spring-boot:run
```

### 生产环境
- Docker容器化部署
- 环境变量配置
- 日志收集
- 监控告警

## 📊 监控

- **健康检查** - `/actuator/health`
- **应用信息** - `/actuator/info`
- **指标数据** - `/actuator/metrics`

## 🎯 下一步计划

### MVP阶段（0-3个月）
- ✅ 用户注册登录
- ✅ 用户画像系统
- ✅ 关卡系统（20关示例）
- ✅ AI对话功能（8个场景）
- ✅ 口语评测功能
- ✅ 作文批改功能
- ✅ 排行榜系统
- ✅ 成就系统
- ⏳ 基础题库（500题）

### 功能完善（3-6个月）
- ⏳ 初中阶段关卡（100关）
- ⏳ 错题本系统
- ⏳ 学习报告生成
- ⏳ 好友系统

### 规模化（6-12个月）
- ⏳ 高中阶段关卡（100关）
- ⏳ 个性化学习路径
- ⏳ 会员系统
- ⏳ 多端支持（小程序、App）

---

**开发完成日期**: 2026-02-20
**版本**: v1.0.0-SNAPSHOT
**状态**: MVP开发完成 ✅
