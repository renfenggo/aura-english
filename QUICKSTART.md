# AuraEnglish 快速启动指南

## 🚀 5分钟快速启动

### 前置要求

确保你的系统已安装：
- ✅ JDK 17+
- ✅ Maven 3.8+
- ✅ Docker Desktop（运行中）
- ✅ Git

### 步骤1: 启动基础设施（2分钟）

**Windows用户：**
```bash
# 双击运行
start.bat
```

**Linux/Mac用户：**
```bash
# 添加执行权限
chmod +x start.sh

# 运行脚本
./start.sh
```

**手动启动：**
```bash
# 进入项目目录
cd aura-english

# 启动Docker容器
docker-compose up -d

# 查看服务状态
docker-compose ps
```

等待所有服务启动完成（约30秒）。

### 步骤2: 配置AI服务（可选，1分钟）

如果你想使用AI功能，需要配置API密钥：

**方式1: 环境变量（推荐）**
```bash
# Windows (PowerShell)
$env:DEEPSEEK_API_KEY="your-deepseek-api-key"
$env:BAIDU_APP_ID="your-baidu-app-id"
$env:BAIDU_API_KEY="your-baidu-api-key"
$env:BAIDU_SECRET_KEY="your-baidu-secret-key"

# Linux/Mac
export DEEPSEEK_API_KEY="your-deepseek-api-key"
export BAIDU_APP_ID="your-baidu-app-id"
export BAIDU_API_KEY="your-baidu-api-key"
export BAIDU_SECRET_KEY="your-baidu-secret-key"
```

**方式2: 修改配置文件**

编辑 `src/main/resources/application.yml`：
```yaml
ai:
  deepseek:
    api-key: your-deepseek-api-key
  baidu:
    speech:
      app-id: your-baidu-app-id
      api-key: your-baidu-api-key
      secret-key: your-baidu-secret-key
```

### 步骤3: 编译并运行（2分钟）

```bash
# 编译项目
mvn clean package -DskipTests

# 运行应用
mvn spring-boot:run
```

看到以下日志表示启动成功：
```
Started AuraEnglishApplication in X.XXX seconds
```

### 步骤4: 访问应用（立即）

- **API文档**: http://localhost:8080/api/doc.html
- **健康检查**: http://localhost:8080/api/actuator/health

### 步骤5: 测试API（可选）

**Windows用户：**
```bash
# 双击运行
test_api.bat
```

**Linux/Mac用户：**
```bash
chmod +x test_api.sh
./test_api.sh
```

**手动测试：**
```bash
# 注册用户
curl -X POST http://localhost:8080/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "student001",
    "password": "Password123!",
    "email": "student@example.com",
    "schoolStage": "JUNIOR",
    "grade": 7
  }'

# 登录
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "student001",
    "password": "Password123!"
  }'
```

## 📊 服务访问地址

| 服务 | 地址 | 用户名/密码 |
|------|------|-----------|
| **应用** | http://localhost:8080/api | - |
| **API文档** | http://localhost:8080/api/doc.html | - |
| **健康检查** | http://localhost:8080/api/actuator/health | - |
| **PostgreSQL** | localhost:5432 | aura/aura123 |
| **Redis** | localhost:6379 | - |
| **RabbitMQ** | http://localhost:15672 | aura/aura123 |
| **MinIO** | http://localhost:9001 | aura/aura123456 |

## 🎯 快速测试流程

### 1. 用户注册登录
```bash
# 1. 注册
POST /v1/auth/register
{
  "username": "student001",
  "password": "Password123!",
  "email": "student@example.com",
  "schoolStage": "JUNIOR",
  "grade": 7
}

# 2. 登录获取Token
POST /v1/auth/login
{
  "username": "student001",
  "password": "Password123!"
}

# 返回: {"code":200,"data":{"token":"eyJhbG..."}}
```

### 2. 查看用户信息
```bash
GET /v1/users/profile
Authorization: Bearer {token}
```

### 3. 开始关卡
```bash
# 获取关卡列表
GET /v1/game/levels?stage=ELEMENTARY

# 开始关卡
POST /v1/game/levels/start
{
  "levelId": 1
}
```

### 4. AI对话
```bash
# 获取对话场景
GET /v1/ai/dialogue/scenes?stage=ELEMENTARY

# 开始对话
POST /v1/ai/dialogue/start
{
  "sceneId": 1
}

# 发送消息
POST /v1/ai/dialogue/send
{
  "sessionId": 1,
  "message": "Hello, how are you?"
}
```

### 5. 查看排行榜
```bash
GET /v1/achievements/leaderboard/level?limit=10
```

## 🔧 常见问题

### Q1: 端口被占用怎么办？

**修改应用端口：**
编辑 `application.yml`：
```yaml
server:
  port: 8081  # 改为其他端口
```

**修改Docker服务端口：**
编辑 `docker-compose.yml`，修改对应服务的端口映射。

### Q2: 数据库连接失败？

检查PostgreSQL是否启动：
```bash
docker-compose ps | grep postgres
```

如果未启动，手动启动：
```bash
docker-compose up -d postgres
```

### Q3: Maven编译失败？

清理并重新编译：
```bash
mvn clean install -U
```

### Q4: AI功能不可用？

检查API密钥配置：
```bash
# 查看环境变量
echo $DEEPSEEK_API_KEY

# 或查看配置文件
cat src/main/resources/application.yml | grep api-key
```

### Q5: 如何查看日志？

应用日志在控制台输出，也可以查看：
```bash
# 实时查看日志
tail -f logs/spring.log

# 或使用Docker日志
docker-compose logs -f aura-english
```

## 🛑 停止应用

```bash
# 停止Spring Boot应用
Ctrl + C

# 停止Docker服务
docker-compose down

# 停止并删除数据卷（清空数据）
docker-compose down -v
```

## 🔄 重启应用

```bash
# 重启Spring Boot
Ctrl + C
mvn spring-boot:run

# 重启Docker服务
docker-compose restart
```

## 📝 开发模式

### 热重载（推荐）

使用Spring Boot DevTools实现热重载：
```bash
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=5005"
```

### IDE调试

1. 在IDE中配置Remote Debug
2. 端口: 5005
3. 启动调试模式

## 🎓 下一步

- 📖 查看 [API文档](http://localhost:8080/api/doc.html)
- 📚 阅读 [项目结构文档](PROJECT_STRUCTURE.md)
- 📋 查看 [开发规格书](../AuraEnglish_Specification.md)
- 🚀 开始开发你的功能！

## 💡 提示

1. **首次启动**可能需要下载依赖，请耐心等待
2. **AI功能**需要配置API密钥才能使用
3. **数据库**会自动初始化，包含示例数据
4. **测试账号**可以使用任意用户名注册
5. **日志级别**默认为DEBUG，方便开发调试

---

**祝你开发愉快！** 🎉
