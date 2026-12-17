# 贡献指南（Contributing）

感谢你愿意改进本项目。上游课程内容来自 [Callous-0923/agent-study](https://github.com/Callous-0923/agent-study)，本仓库主要负责 Windows 本地启动、文档与打包体验。欢迎提交 Issue 或 Pull Request。

## 开发环境

```powershell
git clone <你的 fork 地址>
cd agent-study-personal/agent-study
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m pip install pytest
```

## 提交前自检

```powershell
cd agent-study
.\.venv\Scripts\python.exe -m pytest
```

- 修改章节 `.py` 后，请运行 `python build_html.py --all` 重新生成对应 HTML，或确认 `git diff` 中 HTML 与源码同步。
- 修改启动器（`launcher.ps1` / `start.bat` / `serve_site.py`）后，请至少手动验证菜单 1（打开课程网站）、菜单 2（运行章节）与菜单 4（环境自检）。

## 提交规范

- 保持改动聚焦，一个 PR 解决一个问题。
- 提交信息使用简洁的祈使句，例如 `fix: ...`、`docs: ...`、`feat: ...`。
- 不要提交 `.env`、真实密钥、`.venv/`、缓存或运行时数据库（`.gitignore` 已覆盖）。
- 涉及上游 `agent-study/` 内容的修改，请在 PR 描述中说明原因，并尽量同步回上游。

## 行为准则

参与本项目即表示同意遵守 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)。
