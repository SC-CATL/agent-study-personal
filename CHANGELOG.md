# 更新日志（Changelog）

本项目遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/) 风格。

## [Unreleased]

## [1.0.0] - 2026-12-17

### Added

- 基于上游 `Callous-0923/agent-study`（提交 `0d5e405`，MIT）导入 37 章 AI Agent 全栈课程。
- Windows 一键启动器：`start.bat` + `launcher.ps1`（打开本地课程网站、运行章节、配置 API Key、环境自检、打开项目目录）。
- 本地静态课程网站服务 `serve_site.py`（`http://127.0.0.1:8765/index.html`）。
- `agent-study/.env.example` API Key 配置模板。
- 开源文档：`README.md`、`UPSTREAM.md`、`LICENSE`、`THIRD_PARTY_NOTICES.md`、`CONTRIBUTING.md`、`SECURITY.md`、`CODE_OF_CONDUCT.md`、`.editorconfig`、`.gitignore`、`.gitattributes`。
- GitHub Actions 校验工作流 `.github/workflows/validate.yml`。

### Changed

- 启动器以 UTF-8 运行 Python（`PYTHONUTF8=1`、`PYTHONIOENCODING=utf-8`），修复 Windows 默认 GBK 控制台下章节输出 emoji/中文报 `UnicodeEncodeError` 的问题。
- 桌面文件夹与快捷方式改为英文命名：`agent-study-personal` / `Agent Study`。

### Verified

- `pytest`：9 passed, 134 subtests passed。
- 启动器菜单 1/2/4 实测通过（本地网站 200、Ch14 运行成功、环境自检通过）。
