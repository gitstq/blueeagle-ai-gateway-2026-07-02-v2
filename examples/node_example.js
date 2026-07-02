/**
 * BlueEagle AI Gateway - Node.js 调用示例
 * 官方文档: https://ahg.codes
 */

import OpenAI from 'openai';

// 初始化客户端，只需修改 apiKey 和 baseURL
const client = new OpenAI({
  apiKey: 'YOUR_BLUEEAGLE_API_KEY', // 从 https://ahg.codes 控制台获取
  baseURL: 'https://ahg.codes/v1',
});

/**
 * 基础对话示例
 */
async function chatCompletion() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: 'Hello, BlueEagle!' },
    ],
  });
  console.log('Assistant:', response.choices[0].message.content);
}

/**
 * 流式输出示例
 */
async function chatWithStream() {
  const stream = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [{ role: 'user', content: 'Tell me a short joke.' }],
    stream: true,
  });

  process.stdout.write('Assistant: ');
  for await (const chunk of stream) {
    if (chunk.choices[0]?.delta?.content) {
      process.stdout.write(chunk.choices[0].delta.content);
    }
  }
  process.stdout.write('\n');
}

/**
 * 调用 Claude 模型示例
 */
async function useClaude() {
  const response = await client.chat.completions.create({
    model: 'claude-3-5-sonnet-20241022',
    messages: [{ role: 'user', content: 'Explain quantum computing in Chinese.' }],
  });
  console.log('Claude:', response.choices[0].message.content);
}

/**
 * 调用 Gemini 模型示例
 */
async function useGemini() {
  const response = await client.chat.completions.create({
    model: 'gemini-1.5-pro-latest',
    messages: [{ role: 'user', content: 'Summarize the benefits of AI gateways.' }],
  });
  console.log('Gemini:', response.choices[0].message.content);
}

// 运行示例
(async () => {
  try {
    await chatCompletion();
    // await chatWithStream();
    // await useClaude();
    // await useGemini();
  } catch (error) {
    console.error('Error:', error.message);
  }
})();
