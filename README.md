# Agent Study Personal

> 基于开源项目 [Callous-0923/agent-study](https://github.com/Callous-0923/agent-study) 搭建的 AI Agent 全栈学习项目，已配置好 Windows 桌面一键启动器与 Python 虚拟环境说明。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Python](https://img.shields.io/badge/Python-3.10%2B-blue?logo=python&logoColor=white)](https://www.python.org/)
[![Upstream](https://img.shields.io/badge/upstream-Callous--0923%2Fagent--study-lightgrey)](https://github.com/Callous-0923/agent-study)

## 项目简介

本项目是一套面向求职与工程实践的 **37 章 AI Agent 全栈学习课程**（上游原作者 Callous-0923，MIT 协议）：

- 从 ReAct 循环、Agent 核心组件，到 LangGraph、多智能体、RAG、MCP / A2A 协议、DSPy、流式架构、可观测性、安全与评测；
- 每章都是可独立运行的 `.py` 讲义，同时提供离线 HTML 版本与本地课程网站；
- 本仓库在上游基础上增加了 **Windows 一键启动器**（`start.bat` + `launcher.ps1`）、本地静态网站服务（`serve_site.py`）、`.env.example` 配置模板与更完整的 `.gitignore`，并记录上游来源。

## 来源与致谢

| 项目 | 信息 |
|---|---|
| 上游仓库 | <https://github.com/Callous-0923/agent-study> |
| 上游作者 | Callous-0923 |
| 上游许可证 | MIT（Copyright (c) 2026 Callous-0923） |
| 采用的提交 | `0d5e405181254f886b1b009732a95030a5f7c653`（2026-09-05） |
| 获取日期 | 2026-12-17（codeload zip 下载，未含 `.git`） |
| 本地维护 | SC-CATL |
| 本仓库许可证 | MIT，详见 [LICENSE](LICENSE)（上游 `agent-study/LICENSE` 原样保留） |

更详细的来源、改动清单与同步上游方法见 [UPSTREAM.md](UPSTREAM.md)。

## 目录结构

```
agent-study-personal/
├─ start.bat                 # Windows 启动入口（双击）
├─ launcher.ps1              # 交互式启动菜单（PowerShell 5.1+）
├─ serve_site.py             # 本地课程网站静态服务
├─ README.md                 # 本文件
├─ UPSTREAM.md               # 上游来源与本地改动记录
├─ LICENSE                   # MIT（含上游与本项目版权声明）
├─ .gitignore
└─ agent-study/              # 上游课程（37 章可执行讲义 + 离线 HTML + 测试）
   ├─ .env.example           # API Key 模板（本地新增）
   ├─ chapter_00_overview/ ... chapter_36_defense/
   ├─ tests/                 # 项目自带测试
   ├─ index.html             # 本地课程网站首页
   ├─ README.md / README_EN.md
   └─ LICENSE                # 上游 MIT 许可证（原样保留）
```

## 快速开始（Windows）

### 1. 一键启动

双击 `start.bat`（或桌面快捷方式 `Agent Study`），进入菜单：

| 菜单 | 作用 |
|---|---|
| `1` 打开课程网站 | 启动本地服务 <http://127.0.0.1:8765/index.html> 并自动打开浏览器，可离线阅读全部 37 章 |
| `2` 运行章节代码 | 列出全部章节，输入编号（如 `0`、`8`、`14`、`36`）即运行对应 `.py` 讲义 |
| `3` 配置 API Key | 根据 `.env.example` 创建/用记事本打开 `agent-study/.env`（仅 Ch1–5 等调用大模型的章节需要） |
| `4` 环境自检 | 检查依赖导入并运行项目自带测试 |
| `5` 打开项目文件夹 | 在资源管理器中打开 `agent-study/` |

### 2. 首次配置环境

启动器会自动使用 `agent-study/.venv/Scripts/python.exe`。若在新机器上克隆本仓库（`.venv` 不会入库），先执行：

```powershell
cd agent-study
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m pip install pytest
```

### 3. 手动运行（可选）

```powershell
cd agent-study
.\.venv\Scripts\python.exe chapter_14_sqlite\14_sqlite_agent_storage.py
.\.venv\Scripts\python.exe -m pytest
```

### 4. API Key 配置（仅部分章节需要）

复制 `agent-study/.env.example` 为 `agent-study/.env` 并填入：

```env
OPENAI_API_KEY=sk-your-api-key-here
OPENAI_BASE_URL=https://api.openai.com/v1
LLM_MODEL=gpt-5.6-terra
```

也支持 DeepSeek / 通义千问等兼容 OpenAI 协议的接口，修改 `OPENAI_BASE_URL` 与 `LLM_MODEL` 即可。大部分章节仅依赖 Python 标准库，无需 API Key。

## 使用示例

```powershell
# 示例 1：运行不需要 API Key 的第 14 章（SQLite 持久化）
cd agent-study
.\.venv\Scripts\python.exe chapter_14_sqlite\14_sqlite_agent_storage.py
# 输出末尾：
#   📏 文件大小: 73,728 bytes
#   ✅ 第14章完成！

# 示例 2：运行第 26 章（模型路由策略）
.\.venv\Scripts\python.exe chapter_26_model_routing\26_model_routing.py
# 输出末尾：
#   CostAware: 在质量下限与预算约束下选择
#   ✅ 第26章完成！

# 示例 3：启动本地课程网站后访问
#   http://127.0.0.1:8765/index.html          课程首页
#   http://127.0.0.1:8765/chapter_10_mcp/10_mcp_deepdive.html   第 10 章讲义
```

## 本地增强说明

- **启动器**：`launcher.ps1` 将控制台输出设为 UTF-8，并设置 `PYTHONUTF8=1`、`PYTHONIOENCODING=utf-8`，避免 Windows 默认 GBK 控制台下章节打印 emoji/中文时出现 `UnicodeEncodeError`。
- **本地网站**：`serve_site.py` 只监听 `127.0.0.1:8765`，重复启动不会冲突；关闭最小化的服务窗口即可停止。
- **安全**：`.env`、`*.env`、`.venv/`、缓存、`*.db` 等均在 `.gitignore` 中，仓库不包含任何真实密钥或个人数据。

## 课程章节（37 章 · 7 层递进）

| 层次 | 章节 | 主题 |
|---|---|---|
| 1 理论基础 | Ch0–Ch3 | 课程概览、第一个 Agent、核心组件、Agent 类型 |
| 2 工程实践 | Ch4–Ch7 | LangChain/LangGraph、多智能体、评估测试、面试准备 |
| 3 深度技术 | Ch8–Ch12 | Claude Code 架构、RAG、MCP、Tool Calling、生产基础设施 |
| 4 工程化与前沿 | Ch13–Ch18 | FastAPI、SQLite、A2A、MemGPT/Letta、Computer Use、安全护栏 |
| 5 高级架构 | Ch19–Ch24 | Workflow 模式、Context Engineering、Streaming、DSPy、代码 Agent、可观测性 |
| 6 基础补强 | Ch25–Ch28 | 向量数据库、模型路由、Prompt 工程、语义缓存 |
| 7 专家进阶 | Ch29–Ch36 | 多模态、可靠性、评测体系、Self-Improving、Prompt Cache、微调、数据飞轮、纵深安全 |

每章详细内容见 [`agent-study/README.md`](agent-study/README.md) 或本地课程网站。

## 测试

```powershell
cd agent-study
.\.venv\Scripts\python.exe -m pytest
```

上游提交自带的校验工作流位于 `agent-study/.github/workflows/validate.yml`。本地已验证：`9 passed, 134 subtests passed`。

## 贡献指引

欢迎提交 Issue 或 Pull Request。开始之前请阅读 [CONTRIBUTING.md](CONTRIBUTING.md)；参与本项目即表示同意遵守 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)。安全问题请按 [SECURITY.md](SECURITY.md) 私密报告，不要公开提交 Issue。

## 许可证

本项目采用 [MIT License](LICENSE)。上游课程内容版权归 Callous-0923 所有（见 `agent-study/LICENSE`）；启动器、本地适配与文档的修改版权归 SC-CATL 所有。转载请注明来源。
