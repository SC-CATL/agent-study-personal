# 上游来源记录（Upstream Provenance）

本仓库基于以下开源项目构建，特此记录来源、版本与本地改动，以便追溯与遵守许可证。

## 上游项目

| 项目 | 信息 |
|---|---|
| 仓库 | [Callous-0923/agent-study](https://github.com/Callous-0923/agent-study) |
| 作者 | Callous-0923 |
| 许可证 | MIT（Copyright (c) 2026 Callous-0923） |
| 上游主分支 | `main` |
| 采用的提交 | `0d5e405181254f886b1b009732a95030a5f7c653` |
| 提交时间 | 2026-09-05T15:43:55Z |
| 提交说明 | Merge pull request #1: Add ClawBench to agent benchmarking |
| 获取方式 | 2026-12-17 通过 `https://codeload.github.com/Callous-0923/agent-study/zip/refs/heads/main` 下载 zip 解压（未包含 `.git` 目录） |
| 上游主页 | https://agent-study-ruddy.vercel.app |
| 课程文档 | https://callous-0923.github.io/agent-study/ |

上游项目是一套 37 章的 AI Agent 全栈学习课程，每章为可独立运行的 Python 讲义，并附带离线 HTML 讲义与静态站点。上游 `LICENSE` 原样保留在 `agent-study/LICENSE`。

## 本地新增与修改

### 新增文件（本仓库根目录）

| 文件 | 说明 |
|---|---|
| `start.bat` | Windows 启动入口（纯 ASCII，调用 `launcher.ps1`） |
| `launcher.ps1` | 交互式启动菜单：打开本地课程网站、运行章节、配置 API Key、环境自检、打开项目目录 |
| `serve_site.py` | 本地静态服务器（`http://127.0.0.1:8765/index.html`），自动打开浏览器，端口已占用时直接复用 |
| `README.md` | 本仓库主说明文档 |
| `UPSTREAM.md` | 本文件，记录上游来源与改动 |
| `LICENSE` | MIT 许可证，同时保留上游与本地修改的版权声明 |
| `.gitignore` | 忽略虚拟环境、缓存、`.env` 与运行时数据库等 |

### 新增文件（`agent-study/` 内）

| 文件 | 说明 |
|---|---|
| `agent-study/.env.example` | API Key 配置模板（占位符，不含任何真实密钥） |

### 本地生成、未提交的内容

| 路径 | 说明 |
|---|---|
| `agent-study/.venv/` | 本地 Python 3.12 虚拟环境（已安装 `requirements.txt` 依赖与 `pytest`），已被 `.gitignore` 忽略 |
| `agent-study/.pytest_cache/`、`**/__pycache__/` | 运行与测试产生的缓存，已忽略 |
| `agent-study/chapter_14_sqlite/agent_store.db` | 运行第 14 章生成的示例 SQLite 数据库，已忽略 |
| `agent-study/.env` | 本地 API Key 配置（若创建），已忽略，绝不提交 |

除上述新增文件外，`agent-study/` 下的上游源码、HTML 讲义、测试与文档均未修改。

## 同步上游更新

本地目录不是 git clone，如需合入上游更新，可手动对比：

```powershell
git clone https://github.com/Callous-0923/agent-study.git upstream-tmp
# 对比 upstream-tmp 与本地 agent-study/ 的差异（排除 .venv、.env、.env.example、缓存与数据库）
```

或在上游 GitHub 页面查看 `0d5e405..main` 之间的提交记录后手动合并。
