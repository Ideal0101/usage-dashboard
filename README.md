# Usage Dashboard — 多端 AI Agent 本地使用统计看板

一款轻量化、开箱即用的本地 AI 使用统计插件与网页看板，帮你一站式查看常用 AI 编程工具的 Token 消耗、活跃天数与使用习惯。

> **纯读取本地数据，无泄漏API Key、对话内容和隐私数据的危害**

---

## 核心功能

### 1. 四端 Agent 统一统计
自动识别本机已安装的 AI 工具日志，未安装或暂无日志的模块会自动标记「未检测到本地日志」，互不影响：
- **Antigravity**：`~/.gemini/antigravity/brain`
- **GPT（Codex 桌面端 & CLI）**：`~/.codex/sessions`
- **Claude（Claude Code）**：`~/.claude/projects`（兼容 `CLAUDE_CONFIG_DIR`）
- **DeepSeek（DeepSeek Harness）**：`~/.dsh/sessions`（兼容 `$DSH_HOME`，原生支持 `.jsonl` 与 `.jsonl.zstd` 压缩日志，同时自动聚合其他 Agent 中的 `deepseek*` 模型调用）

### 2. 清晰直观的数据看板
- **6 项核心指标**：会话数、消息数、总词元数（附输入 / 缓存命中 / 输出拆分）、活跃天数、本地高峰时段、常用模型。
- **26 周活跃热力图**：GitHub 风格日历热力图，鼠标悬停即可查看任意一天的精确 Token 消耗量与消息数。
- **模型与分账号视图**：独立 **「模型」** 与 **「账号」** 标签页——主看板概览始终显示**所有账号/API 合计总和**，切到「账号」页可查看不同账号或不同 API 来源各自的占比、会话数与 Token 明细。
- **换号不丢历史（本地持久化账本）**：自动在本地 `~/.gemini/config/usage-dashboard-ledger.json` 记录已扫描的会话汇总；即使切换账号后客户端清理了旧账号的日志文件，历史用量仍会保留在总和与分账号统计中。
- **独立时间筛选**：每个 Agent 模块均可独立切换 **全部 / 30天 / 7天**，支持随时点击 **刷新** 重扫最新日志。

### 3. 自选显示 + 一键折叠
- 首次打开可自由勾选需要展示的 Agent 模块（只看自己常用的工具，隐藏未安装的模块）。
- 选择完成后可一键 **收起** 开关栏，不占用主界面空间；勾选与折叠状态自动持久化保存在本机 `~/.gemini/config/usage-dashboard-prefs.json`，下次打开自动记住。

### 4. 零依赖 · 懒人开箱即用
- 服务端与前端页面已全部打包为单文件（`dist/server.mjs` + `dist/app.html`），**无需 `npm install`**，跨平台支持 Windows / macOS / Linux（仅需本机已安装 Node.js；如需解压 DeepSeek Harness 的 `.jsonl.zstd` 压缩日志，建议使用 Node.js 22.15+ / 24+）。
- **主题自适应**：在 Antigravity 内自动跟随当前深浅色主题，独立网页模式支持右上角一键切换深浅色。

---

## 快速使用

### 方式一：Antigravity 一键安装（推荐）
- **Windows**：解压后双击 **`install-windows.bat`**，重启 Antigravity，点击左侧栏 **「使用统计」**（或右侧辅助面板 **`+` → 使用统计**）即可打开。
- **macOS / Linux**：
  ```bash
  chmod +x install-mac-linux.sh && ./install-mac-linux.sh
  ```
  重启 Antigravity 后在左侧栏打开 **「使用统计」**。

### 方式二：不装任何 Agent，直接浏览器查看（`--web` 模式）
- **Windows**：解压后双击 **`open-web-windows.bat`**，自动弹出本地网页看板。
- **macOS / Linux**：
  ```bash
  chmod +x open-web-mac-linux.sh && ./open-web-mac-linux.sh
  ```
- **命令行**：`node usage-dashboard/dist/server.mjs --web`（可选 `--port=3890` 指定端口）。

### 方式三：接入其他支持 MCP 的 Agent（Codex / Cursor / Claude Code / Cline 等）
在对应客户端的 MCP 配置中添加（例如 Codex 桌面端写在 `~/.codex/config.toml`）：
```json
{
  "mcpServers": {
    "usage-dashboard": {
      "command": "node",
      "args": ["<解压路径>/usage-dashboard/dist/server.mjs"]
    }
  }
}
```
接入后提供两个直观工具：
- **`open_usage_dashboard`**：直接在对话里输出排版好的 Markdown 统计表（只展示你自选开启的模块）。
- **`open_usage_web`**：一键在本地启动 `http://127.0.0.1:3890` 并自动弹出浏览器查看完整交互式热力图看板。

#### Codex 桌面端快捷指令（可选）
把本包里的 `codex-skill/usage` 文件夹复制到 `~/.codex/skills/usage`，重启 Codex 桌面端后即可直接使用：
- 输入 **`/usage`** → 对话内直接展示清晰的 Markdown 统计表；
- 输入 **`/usage web`**（或说「打开热力图」）→ 自动在浏览器弹出完整热力图看板。

---

## 目前暂不支持 / 已知限制

为了避免误解，以下 CLI、工具或场景**当前版本暂不支持**：

1. **暂未内置日志解析的 CLI / IDE 工具**
   - **其他编程 CLI / Agent**：如 `Gemini CLI`、`OpenCode`、`Qwen Code`、`Aider`、`Goose`、`Amp` 等，暂未接入其本地会话日志；
   - **其他 IDE 插件 / 编辑器**：如 `Cursor`、`Windsurf`、`Cline`、`Roo Code`、`Continue`、`GitHub Copilot` 等的本地历史记录暂未适配；
   - **本地推理客户端**：如 `Ollama`、`LM Studio`、`Strata`、`Cherry Studio` 等暂未接入；
   - **纯网页端对话**：如 `chat.deepseek.com`、`chatgpt.com`、`claude.ai`、`gemini.google.com` 等仅存于云端、不在本地落盘日志，纯本地插件无法读取。
2. **纯终端 CLI 的界面限制**
   - `Claude Code CLI`、`Codex CLI`、`DeepSeek Harness CLI` 等纯终端工具虽可按方式三接入 MCP 获取**文字版统计汇总**，但本身不支持 MCP Apps 图形渲染，无法直接在终端内展示热力图；请直接使用本包自带的 **`--web` 浏览器模式**查看完整图形看板。
3. **不读取官方配额百分比**
   - 各平台的 5 小时配额 / 周配额剩余百分比由官方服务端控制，本插件仅基于本地日志统计实际消耗的 Token 数量，无法换算官方剩余配额。
4. **可能因更新不及时导致用量统计缺失**
   - 本插件仅在打开看板或点击「刷新」时扫描本地日志并写入本地账本（不常驻后台监听）。如果客户端在**切换账号、清理缓存或日志轮转**时自动删除了尚未被扫描过的旧日志，这部分用量将无法找回并会导致统计缺失（建议在切号或清理会话前先打开看板刷新一次）。

---

## 关于后续更新

> **持续打磨中**
> 这个小工具目前还在持续完善中，开发者也在边用边研究、慢慢探索和迭代更多顺手的新功能（例如更多本地 Agent 日志适配与更丰富的可视化维度）。如果你在使用中遇到任何日志格式兼容问题，或者有想要的新点子，欢迎随时反馈，一起把它越做越好用！

---

## macOS 原生支持

本插件基于纯 JS/HTML 单文件打包，不含任何平台专属二进制，**原生支持 macOS（含 Apple Silicon M1/M2/M3/M4 芯片）**。

### macOS 使用说明
1. 前往 Releases 页面下载最新版压缩包并解压。
2. 打开终端，输入 `node -v` 确认本机已安装 Node.js（若提示未安装，可通过 Homebrew 执行 `brew install node` 安装，建议 22.15+ / 24+）。
3. 在解压后的目录中执行对应脚本即可直接使用：
   - 安装为 Antigravity 插件：`sh install-mac-linux.sh`（重启 Antigravity 后在左侧栏打开「使用统计」）
   - 直接在浏览器打开热力图看板：`sh open-web-mac-linux.sh`
