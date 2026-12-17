# 第三方许可声明（Third-Party Notices）

## agent-study（上游课程）

- 项目：Callous-0923/agent-study
- 仓库：<https://github.com/Callous-0923/agent-study>
- 许可证：MIT License
- 版权：Copyright (c) 2026 Callous-0923
- 使用范围：本仓库 `agent-study/` 目录下的课程源码、HTML 讲义、测试、文档与静态站点资源均来自上游，上游许可证原文保留在 `agent-study/LICENSE`。
- 采用的提交：`0d5e405181254f886b1b009732a95030a5f7c653`（详见 [UPSTREAM.md](UPSTREAM.md)）

## Python 依赖

`agent-study/requirements.txt` 与 `agent-study/pyproject.toml` 声明的核心运行依赖及其许可证（仅列出主要依赖，具体以各包分发信息为准）：

| 依赖 | 许可证 |
|---|---|
| openai | Apache-2.0 |
| python-dotenv | BSD-3-Clause |
| langchain / langchain-openai | MIT |
| langgraph | MIT |
| numpy | BSD-3-Clause |
| fastapi | MIT |
| pydantic | MIT |
| uvicorn | BSD-3-Clause |
| pytest（开发/测试） | MIT |

上述依赖仅在本地通过 pip 安装，不随本仓库分发。
