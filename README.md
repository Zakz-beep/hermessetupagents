# Hermes Setup & Personalization (`hermessetupagents`)

Optimal personalization, context, memory, and Telegram UX configuration for **Hermes Agent** (no `.env` files).

## What This Fixes
- **Anti-Robot `SOUL.md`**: Removes stiff, repetitive bot templates (*"Tentu, dengan senang hati!"*, *"Semoga membantu!"*). Adapts dynamically between quick 1-line answers, deep quant breakdowns, and natural Indonesian/English discussion.
- **Pre-loaded Context (`memories/USER.md` & `memories/MEMORY.md`)**: Hermes immediately knows your quant toolkit (`~/skills_bot_ai`), preferences, and guardrails on message #1.
- **Telegram Streaming & Clean UX (`config.yaml`)**: Enables live `editMessageText` streaming, hides noisy `tool_progress` spam, auto-cleans temporary bubbles (`cleanup_progress: true`), and tunes persistent memory (`nudge_interval: 8`, `flush_min_turns: 3`).

## Quick Apply on Ubuntu VPS
```bash
git clone https://github.com/Zakz-beep/hermessetupagents.git ~/hermessetupagents
bash ~/hermessetupagents/apply_personalization.sh
```
The script automatically backs up your existing `~/.hermes/` files, preserves your existing `model` / NanoGPT credentials in `~/.hermes/config.yaml`, installs `SOUL.md` + `memories/`, and restarts `hermes gateway`.
