@echo off
chcp 65001 >nul
echo =========================================
echo   AuraEnglish - 快速启动脚本
echo =========================================
echo.

REM 检查Docker是否运行
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker未运行，请先启动Docker Desktop
    pause
    exit /b 1
)

echo ✅ Docker已运行
echo.

REM 启动基础设施
echo 🚀 启动基础设施...
docker-compose up -d

REM 等待服务启动
echo ⏳ 等待服务启动...
timeout /t 10 /nobreak >nul

REM 检查服务状态
echo.
echo 📊 服务状态:
docker-compose ps

echo.
echo =========================================
echo   基础设施启动完成！
echo =========================================
echo.
echo 服务访问地址:
echo   - PostgreSQL: localhost:5432
echo   - Redis: localhost:6379
echo   - RabbitMQ管理界面: http://localhost:15672 (aura/aura123)
echo   - MinIO管理界面: http://localhost:9001 (aura/aura123456)
echo.
echo 下一步:
echo   1. 编译项目: mvn clean package -DskipTests
echo   2. 运行应用: mvn spring-boot:run
echo   3. 访问API文档: http://localhost:8080/api/doc.html
echo.
pause
