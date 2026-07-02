#!/bin/bash
# BlueEagle AI Gateway - curl 调用示例
# 官方文档: https://ahg.codes

API_KEY="YOUR_BLUEEAGLE_API_KEY"  # 从 https://ahg.codes 控制台获取
BASE_URL="https://ahg.codes/v1"

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== BlueEagle AI Gateway - curl 示例 ===${NC}"

# 1. 基础对话示例
echo -e "\n${GREEN}[1] 基础对话 (GPT-4o)${NC}"
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ]
  }' | jq -r '.choices[0].message.content'

# 2. 调用 Claude 模型
echo -e "\n${GREEN}[2] Claude 3.5 Sonnet 调用${NC}"
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "claude-3-5-sonnet-20241022",
    "messages": [{"role": "user", "content": "用一句话介绍蓝鹰AI网关"}]
  }' | jq -r '.choices[0].message.content'

# 3. 调用 Gemini 模型
echo -e "\n${GREEN}[3] Gemini 1.5 Pro 调用${NC}"
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gemini-1.5-pro-latest",
    "messages": [{"role": "user", "content": "What is an AI gateway?"}]
  }' | jq -r '.choices[0].message.content'

# 4. 流式输出示例 (SSE)
echo -e "\n${GREEN}[4] 流式输出 (Stream)${NC}"
curl -s "$BASE_URL/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d '{
    "model": "gpt-4o-mini",
    "messages": [{"role": "user", "content": "Count from 1 to 5"}],
    "stream": true
  }' | while read -r line; do
    if [[ "$line" == data:* ]]; then
      content=$(echo "$line" | sed 's/^data: //' | jq -r '.choices[0].delta.content // empty' 2>/dev/null)
      if [ -n "$content" ]; then
        printf "%s" "$content"
      fi
    fi
  done

echo -e "\n\n${BLUE}=== 示例执行完毕 ===${NC}"
