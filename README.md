<div align="center">

![BlueEagle AI Gateway](https://img.shields.io/badge/BlueEagle-AI%20Gateway-0066FF?style=for-the-badge&logo=openai&logoColor=white)
![Pricing](https://img.shields.io/badge/Price-0.09x%20Official-00C853?style=for-the-badge)
![Recharge](https://img.shields.io/badge/Recharge-1:1%20RMB:USD-FF6D00?style=for-the-badge)
![Native Pool](https://img.shields.io/badge/Native%20Pool-100%25%20Official-2979FF?style=for-the-badge)

# 🦅 蓝鹰AI网关 | BlueEagle AI Gateway

**全球顶尖大模型统一API网关 · 一站式接入所有主流AI模型**

**One API to Access All Leading AI Models — Unified, Fast, Affordable.**

🔗 [https://ahg.codes](https://ahg.codes)

</div>

---

## 🎯 为什么选择蓝鹰？

蓝鹰AI网关是全球开发者的AI基础设施入口。我们以 **1:1 充值比例**（充1元=1美元官方额度）和 **0.09x 消耗倍率**（仅为官方定价的9%），为您提供100%原生官方号池的顶级大模型接入服务。零代码迁移，毫秒级响应，让AI能力触手可及。

> **Why BlueEagle?** We offer a **1:1 recharge ratio** (1 RMB = 1 USD official quota) and a **0.09x consumption rate** (only 9% of official pricing) with 100% native official account pools. Zero-code migration, millisecond response — AI power at your fingertips.

---

## ✨ 核心优势 | Core Advantages

| 特性 | 蓝鹰AI网关 | 说明 |
|------|-----------|------|
| 💰 **0.09x 消耗倍率** | 官方定价的 **9%** | 极致性价比，大幅降低AI调用成本 |
| 💱 **1:1 充值比例** | 1元 = 1美元额度 | 无汇率损耗，充多少得多少 |
| 🏦 **100% 原生官方号池** | 零掺假、零共享、零二次中转 | 官方直连，稳定可靠 |
| ⚖️ **智能负载均衡** | 多账号毫秒级自动故障切换 | 高可用，永不掉线 |
| 🆓 **免费测试额度** | 注册即送 | 零门槛体验 |
| 📡 **完全兼容OpenAI规范** | `/v1/chat/completions` | 零代码迁移，改base_url即用 |
| ♾️ **额度永久有效** | 不清零、不过期 | 用多少付多少 |

---

## 📋 支持模型 | Supported Models

| 提供商 | 模型系列 | 状态 |
|--------|---------|------|
| **OpenAI** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-4, GPT-3.5-Turbo 全系列 | ✅ 已上线 |
| **Anthropic** | Claude 3.5 Sonnet, Claude 3 Opus, Claude 3 Sonnet, Claude 3 Haiku 全系列 | ✅ 已上线 |
| **Google** | Gemini 1.5 Pro, Gemini 1.5 Flash, Gemini Ultra 全系列 | ✅ 已上线 |
| **Antigravity** | 全系列 | ✅ 已上线 |
| **DeepSeek** | DeepSeek-V3, DeepSeek-R1, DeepSeek-Coder | 🚧 即将支持 |
| **Alibaba** | 通义千问 Qwen 全系列 | 🚧 即将支持 |
| **Meta** | Llama 3 全系列 | 🚧 即将支持 |

> 所有模型均通过 **100% 原生官方API** 直接调用，无中间商、无质量损耗。

---

## 🚀 快速开始 | Quick Start

只需将您的 OpenAI SDK `base_url` 修改为 `https://ahg.codes/v1`，即可零代码迁移。

> Just change your OpenAI SDK `base_url` to `https://ahg.codes/v1` — zero code changes required.

### 1. curl 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_BLUEEAGLE_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [{"role": "user", "content": "Hello, BlueEagle!"}]
  }'
```

### 2. Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_BLUEEAGLE_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[{"role": "user", "content": "Hello, BlueEagle!"}]
)

print(response.choices[0].message.content)
```

### 3. Node.js 示例

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_BLUEEAGLE_API_KEY',
  baseURL: 'https://ahg.codes/v1',
});

async function main() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [{ role: 'user', content: 'Hello, BlueEagle!' }],
  });
  console.log(response.choices[0].message.content);
}

main();
```

📁 更多示例代码见 [`examples/`](examples/) 目录。

---

## 💰 充值与计费 | Pricing

### 计费公式

```
实际扣费 = 官方定价 × 0.09
Real Cost = Official Price × 0.09
```

### 示例对比

| 模型 | 官方定价 (USD/1K tokens) | 蓝鹰定价 (等效USD/1K tokens) | 节省比例 |
|------|-------------------------|---------------------------|---------|
| GPT-4o Input | $0.005 | $0.00045 | **91%** |
| GPT-4o Output | $0.015 | $0.00135 | **91%** |
| Claude 3.5 Sonnet Input | $0.003 | $0.00027 | **91%** |
| Claude 3.5 Sonnet Output | $0.015 | $0.00135 | **91%** |
| Gemini 1.5 Pro Input | $0.0035 | $0.000315 | **91%** |

### 充值说明

- **充值比例**: 1元人民币 = 1美元官方额度（**1:1 零损耗**）
- **计费方式**: 按量计费，用多少扣多少
- **额度有效期**: **永久有效，不清零、不过期**
- **最低充值**: 无门槛，支持任意金额

---

## ⚔️ 竞品对比 | Comparison

| 维度 | 蓝鹰AI网关 | 其他中转站A | 其他中转站B | 官方直连 |
|------|-----------|-----------|-----------|---------|
| 消耗倍率 | **0.09x** | 0.5x ~ 1.0x | 0.3x ~ 0.8x | 1.0x |
| 充值比例 | **1:1** | 1:0.7 | 1:0.8 | - |
| 原生号池 | ✅ **100%官方** | ❌ 共享池 | ❌ 二次中转 | ✅ 官方 |
| 负载均衡 | ✅ 多账号智能 | ❌ 单点 | ❌ 单点 | - |
| 故障切换 | ✅ 毫秒级自动 | ❌ 手动 | ❌ 无 | - |
| 免费测试 | ✅ 注册即送 | ❌ 需充值 | ❌ 部分支持 | ❌ 无 |
| 额度有效期 | ♾️ **永久** | 30天~90天 | 60天 | - |
| 兼容OpenAI规范 | ✅ 完全兼容 | ⚠️ 部分兼容 | ⚠️ 部分兼容 | ✅ |

---

## 🛡️ 稳定性保障 | Reliability

- **多账号智能轮询**: 分布式官方账号池，自动分配最优节点
- **毫秒级故障切换**: 单点异常自动无缝切换，业务零感知
- **实时监控告警**: 7×24小时服务质量监控
- **全球CDN加速**: 边缘节点就近接入，延迟低至50ms

---

## 📞 联系与支持 | Contact & Support

- 🌐 **官方网站**: [https://ahg.codes](https://ahg.codes)
- 💬 **技术支持**: 请通过官网控制台联系在线客服
- 📧 **商务合作**: 请通过官网提交合作意向

---

## ⚠️ 免责声明 | Disclaimer

> 本项目仓库仅作为 **BlueEagle AI Gateway（蓝鹰AI网关）** 的官方技术文档与接入指南，旨在帮助开发者快速了解并使用服务。
>
> 1. 本仓库不包含任何模型权重或源代码，所有AI服务均由各模型官方通过标准API提供。
> 2. 使用者应遵守各模型提供商（OpenAI、Anthropic、Google等）的服务条款与使用政策。
> 3. 禁止将本服务用于任何违法、违规或侵犯他人权益的用途。
> 4. 服务价格与可用模型可能随官方政策调整，请以 [ahg.codes](https://ahg.codes) 实时信息为准。
> 5. 本仓库及所属服务与 OpenAI、Anthropic、Google、Meta、DeepSeek、阿里巴巴等模型提供商无直接关联。

---

<div align="center">

**🦅 蓝鹰AI网关 — 让每一次AI调用都物超所值**

**BlueEagle AI Gateway — Every AI Call, Unbeatable Value.**

[https://ahg.codes](https://ahg.codes)

</div>
