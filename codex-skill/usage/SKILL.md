---
name: usage
description: Show local AI usage statistics (Antigravity, GPT/Codex, Claude Code, DeepSeek) directly in chat as a clean table, or open the interactive heatmap dashboard in the browser.
---

# Local Usage Dashboard

When the user invokes `/usage` or asks to see their local AI token/session usage:

1. Call the `usage_dashboard` MCP tool `open_usage_dashboard` and display the returned Markdown usage table directly to the user without collapsing it.
2. If the user asks for the visual heatmap / web dashboard (e.g. `/usage web`, "打开网页", "看热力图"), also call `open_usage_web` to launch the interactive local dashboard in their browser and share the local URL.
