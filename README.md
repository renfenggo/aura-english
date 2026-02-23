# AuraEnglish (灵动英语)

**AI驱动的K12英语自学平台** - 通过游戏化闯关和AI对话，让英语学习变得有趣高效

## 📖 项目简介

AuraEnglish是一款面向小学、初中、高中学生的沉浸式AI英语自学平台。通过"AI对话 + 游戏闯关"的创新模式，打破传统枯燥刷题，强调"学以致用"，在游戏中提升学生的读、写、说、做题能力。

### 核心特性

- 🎮 **游戏化学习**：关卡闯关、成就系统、排行榜
- 🤖 **AI智能对话**：情景对话练习，实时纠错与指导
- 🎤 **口语评测**：发音准确度、流利度、完整度多维度评测
- ✍️ **作文批改**：智能批改，多维度评分，详细反馈
- 📊 **个性化学习**：自适应学习路径，智能推荐
- 👥 **社交互动**：好友系统、排行榜、成就分享

## 🛠️ 技术栈

### 后端
- **框架**: Spring Boot 3.2.2
- **数据库**: PostgreSQL 15
- **缓存**: Redis 7
- **消息队列**: RabbitMQ 3.12
- **对象存储**: MinIO
- **认证**: Spring Security + JWT
- **API文档**: Knife4j (Swagger)

### 前端（计划中）
- **框架**: Vue 3 + TypeScript
- **构建工具**: Vite
- **UI库**: Element Plus

## 📦 项目结构

```
aura-english/
├── src/main/java/com/auraenglish/
│   ├── config/              # 配置类
│   │   ├── SecurityConfig.java
│   │   ├── WebSocketConfig.java
│   │   └── JwtAuthenticationFilter.java
│   ├── controller/          # 控制器
│   │   ├── AuthController.java
│   │   └── UserController.java
│   ├── service/            # 业务服务
│   │   ├── user/
│   │   ├── game/
│   │   ├── ai/
│   │   └── content/
│   ├── repository/         # 数据访问层
│   ├── entity/            # 实体类
│   │   ├── User.java
│   │   └── UserProfile.java
│   ├── dto/               # 数据传输对象
│   ├── vo/                # 视图对象
│   ├── util/              # 工具类
│   │   └── JwtUtil.java
│   └── exception/         # 异常处理
├── src/main/resources/
│   ├── application.yml    # 应用配置
│   └── schema.sql        # 数据库初始化脚本
├── docker-compose.yml     # Docker编排配置
└── pom.xml               # Maven配置
```

## 🚀 快速开始

### 前置要求

- JDK 17+
- Maven 3.8+
- Docker & Docker Compose
- Git

### 1. 克隆项目

```bash
git clone https://github.com/yourusername/aura-english.git
cd aura-english
```

### 2. 启动基础设施

```bash
# 启动 PostgreSQL, Redis, RabbitMQ, MinIO
docker-compose up -d

# 查看服务状态
docker-compose ps
```

服务访问地址：
- PostgreSQL: `localhost:5432`
- Redis: `localhost:6379`
- RabbitMQ: `localhost:15672` (管理界面，用户名/密码: aura/aura123)
- MinIO: `localhost:9001` (管理界面，用户名/密码: aura/aura123456)

### 3. 配置环境变量

创建 `.env` 文件或设置环境变量：

```bash
# AI服务配置（可选，用于AI功能）
export DEEPSEEK_API_KEY=your-deepseek-api-key
export BAIDU_APP_ID=your-baidu-app-id
export BAIDU_API_KEY=your-baidu-api-key
export BAIDU_SECRET_KEY=your-baidu-secret-key
```

### 4. 构建并运行

```bash
# 编译项目
mvn clean package -DskipTests

# 运行应用
java -jar target/aura-english-1.0.0-SNAPSHOT.jar

# 或使用Maven运行
mvn spring-boot:run
```

### 5. 访问应用

- **API文档**: http://localhost:8080/api/doc.html
- **健康检查**: http://localhost:8080/api/actuator/health

## 📚 API文档

启动应用后，访问 Swagger UI 查看完整的API文档：

http://localhost:8080/api/doc.html

### 主要接口

#### 认证接口

```bash
# 用户注册
POST /api/v1/auth/register
{
  "username": "student001",
  "password": "Password123!",
  "email": "student@example.com",
  "schoolStage": "JUNIOR",
  "grade": 7
}

# 用户登录
POST /api/v1/auth/login
{
  "username": "student001",
  "password": "Password123!"
}
```

#### 用户接口

```bash
# 获取用户信息（需要认证）
GET /api/v1/users/profile
Authorization: Bearer {token}
```

## 🎮 游戏化设计

### 学段主题

| 学段 | 主题 | 关卡数 | 特色 |
|------|------|--------|------|
| 小学 | 魔法宠物岛 | 100关 | 与宠物对话、喂养宠物学习单词 |
| 初中 | 城市生存赛 | 200关 | 机场、购物、求职等真实场景 |
| 高中 | 时空辩论赛 | 200关 | 与历史人物对话、辩论演讲 |

### 关卡类型

- **词汇关**: 单词认读、拼写
- **语法关**: 句型练习、填空
- **听力关**: 听音选图、听写
- **口语关**: 情景对话、朗读
- **阅读关**: 短文理解、问答
- **写作关**: 作文练习

## 🤖 AI功能

### AI对话

基于DeepSeek API的智能对话系统，支持：
- 情景对话练习
- 实时语法纠正
- 发音指导
- 个性化反馈

### 口语评测

集成百度语音API，提供多维度评测：
- 准确度 (Accuracy)
- 流利度 (Fluency)
- 完整度 (Completeness)
- 语调 (Intonation)

### 作文批改

基于GPT模型的智能批改：
- 内容完整性评估
- 语法错误检测
- 词汇丰富度分析
- 句式多样性评价
- 逻辑连贯性检查

## 💰 成本控制

### AI服务成本优化

| 优化措施 | 节省比例 | 说明 |
|---------|---------|------|
| 对话缓存 | 30% | 相似问题复用答案 |
| 口语分级评测 | 40% | 简单评测用便宜API |
| 作文分级批改 | 50% | 初稿用GPT-3.5，终稿用GPT-4 |
| 用户配额管理 | - | 免费用户限制调用次数 |

### 月度成本估算（1000活跃用户）

- **优化前**: ¥8,775/月
- **优化后**: ¥4,672.5/月
- **节省**: 47%

## 🧪 测试

```bash
# 运行所有测试
mvn test

# 运行特定测试
mvn test -Dtest=UserServiceTest

# 生成测试覆盖率报告
mvn jacoco:report
```

## 📊 监控

应用集成了Spring Actuator，提供健康检查和监控端点：

- **健康检查**: `/actuator/health`
- **应用信息**: `/actuator/info`
- **指标数据**: `/actuator/metrics`

## 🔒 安全

- **认证**: JWT Token认证
- **密码加密**: BCrypt加密
- **HTTPS**: 生产环境强制HTTPS
- **CORS**: 配置跨域访问
- **SQL注入防护**: JPA参数化查询
- **XSS防护**: 输入验证和输出编码

## 📝 开发指南

### 代码规范

- 遵循阿里巴巴Java开发规范
- 使用Lombok简化代码
- 统一使用SLF4J记录日志
- 所有API返回统一格式

### 提交规范

```bash
feat: 新功能
fix: 修复bug
docs: 文档更新
style: 代码格式调整
refactor: 代码重构
test: 测试相关
chore: 构建/工具相关
```

### 分支管理

- `main`: 生产分支
- `develop`: 开发分支
- `feature/*`: 功能分支
- `hotfix/*`: 紧急修复分支

## 🗺️ 路线图

### MVP阶段 (0-3个月)
- [x] 用户注册登录
- [x] 用户画像系统
- [ ] 关卡系统（小学阶段20关）
- [ ] AI对话功能（基础场景5个）
- [ ] 口语评测功能
- [ ] 基础题库（500题）

### 功能完善 (3-6个月)
- [ ] 初中阶段关卡（100关）
- [ ] 作文批改功能
- [ ] 错题本系统
- [ ] 学习报告生成
- [ ] 好友系统

### 规模化 (6-12个月)
- [ ] 高中阶段关卡（100关）
- [ ] 个性化学习路径
- [ ] 会员系统
- [ ] 多端支持（小程序、App）

## 🤝 贡献

欢迎贡献代码！请查看 [CONTRIBUTING.md](CONTRIBUTING.md) 了解详情。

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 📧 联系方式

- 项目负责人: [待定]
- 技术支持: [待定]
- 邮箱: support@auraenglish.com

## 🙏 致谢

感谢以下开源项目：
- Spring Boot
- PostgreSQL
- Redis
- RabbitMQ
- MinIO
- DeepSeek
- 百度AI开放平台

---

**AuraEnglish** - 让英语学习变得有趣！ 🎉
