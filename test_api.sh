#!/bin/bash

echo "========================================="
echo "  AuraEnglish API 测试脚本"
echo "========================================="
echo ""

BASE_URL="http://localhost:8080/api"

echo "1. 测试健康检查..."
curl -s "$BASE_URL/actuator/health" | jq .
echo ""

echo "2. 测试用户注册..."
REGISTER_RESPONSE=$(curl -s -X POST "$BASE_URL/v1/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "test_user_001",
    "password": "Test123456!",
    "email": "test@example.com",
    "schoolStage": "JUNIOR",
    "grade": 7
  }')
echo "$REGISTER_RESPONSE" | jq .
TOKEN=$(echo "$REGISTER_RESPONSE" | jq -r '.data.token')
echo ""

echo "3. 测试用户登录..."
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/v1/auth/login" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "test_user_001",
    "password": "Test123456!"
  }')
echo "$LOGIN_RESPONSE" | jq .
TOKEN=$(echo "$LOGIN_RESPONSE" | jq -r '.data.token')
echo ""

echo "4. 测试获取用户信息..."
curl -s -X GET "$BASE_URL/v1/users/profile" \
  -H "Authorization: Bearer $TOKEN" | jq .
echo ""

echo "5. 测试获取关卡列表..."
curl -s -X GET "$BASE_URL/v1/game/levels?stage=ELEMENTARY" | jq .
echo ""

echo "6. 测试获取对话场景..."
curl -s -X GET "$BASE_URL/v1/ai/dialogue/scenes?stage=ELEMENTARY" | jq .
echo ""

echo "7. 测试获取成就列表..."
curl -s -X GET "$BASE_URL/v1/achievements" \
  -H "Authorization: Bearer $TOKEN" | jq .
echo ""

echo "8. 测试获取排行榜..."
curl -s -X GET "$BASE_URL/v1/achievements/leaderboard/level?limit=10" | jq .
echo ""

echo "========================================="
echo "  测试完成！"
echo "========================================="
