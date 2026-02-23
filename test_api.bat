@echo off
chcp 65001 >nul
echo =========================================
echo   AuraEnglish API 测试脚本
echo =========================================
echo.

set BASE_URL=http://localhost:8080/api

echo 1. 测试健康检查...
curl -s "%BASE_URL%/actuator/health"
echo.
echo.

echo 2. 测试用户注册...
curl -s -X POST "%BASE_URL%/v1/auth/register" ^
  -H "Content-Type: application/json" ^
  -d "{\"username\":\"test_user_001\",\"password\":\"Test123456!\",\"email\":\"test@example.com\",\"schoolStage\":\"JUNIOR\",\"grade\":7}"
echo.
echo.

echo 3. 测试用户登录...
curl -s -X POST "%BASE_URL%/v1/auth/login" ^
  -H "Content-Type: application/json" ^
  -d "{\"username\":\"test_user_001\",\"password\":\"Test123456!\"}"
echo.
echo.

echo 4. 测试获取关卡列表...
curl -s -X GET "%BASE_URL%/v1/game/levels?stage=ELEMENTARY"
echo.
echo.

echo 5. 测试获取对话场景...
curl -s -X GET "%BASE_URL%/v1/ai/dialogue/scenes?stage=ELEMENTARY"
echo.
echo.

echo 6. 测试获取排行榜...
curl -s -X GET "%BASE_URL%/v1/achievements/leaderboard/level?limit=10"
echo.
echo.

echo =========================================
echo   测试完成！
echo =========================================
echo.
echo 提示: 请先启动应用后再运行测试
echo 启动方式: mvn spring-boot:run
echo.
pause
