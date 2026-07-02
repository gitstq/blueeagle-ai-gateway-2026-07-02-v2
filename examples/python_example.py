"""
BlueEagle AI Gateway - Python 调用示例
官方文档: https://ahg.codes
"""

from openai import OpenAI

# 初始化客户端，只需修改 base_url 和 api_key
client = OpenAI(
    api_key="YOUR_BLUEEAGLE_API_KEY",  # 从 https://ahg.codes 控制台获取
    base_url="https://ahg.codes/v1"
)


def chat_completion():
    """基础对话示例"""
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "You are a helpful assistant."},
            {"role": "user", "content": "Hello, BlueEagle!"}
        ]
    )
    print("Assistant:", response.choices[0].message.content)


def chat_with_stream():
    """流式输出示例"""
    stream = client.chat.completions.create(
        model="gpt-4o",
        messages=[{"role": "user", "content": "讲一个短笑话"}],
        stream=True
    )
    print("Assistant: ", end="", flush=True)
    for chunk in stream:
        if chunk.choices[0].delta.content:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print()


def use_claude():
    """调用 Claude 模型示例"""
    response = client.chat.completions.create(
        model="claude-3-5-sonnet-20241022",
        messages=[{"role": "user", "content": "用中文解释量子计算"}]
    )
    print("Claude:", response.choices[0].message.content)


def use_gemini():
    """调用 Gemini 模型示例"""
    response = client.chat.completions.create(
        model="gemini-1.5-pro-latest",
        messages=[{"role": "user", "content": "Summarize the benefits of AI gateways."}]
    )
    print("Gemini:", response.choices[0].message.content)


if __name__ == "__main__":
    chat_completion()
    # chat_with_stream()
    # use_claude()
    # use_gemini()
