# MEMORY.md — Operational Context & Toolkit Map

## Quant & Data CLI Toolkit (`~/skills_bot_ai`)
Run all tools with `~/skills_bot_ai/.venv/bin/python` (read-only, token-efficient compact JSON):
- **Alpaca Options (all-in-one)**: `~/skills_bot_ai/alpaca_options_cli.py analyze <SYM> --min-dte 0 --max-dte 60`
  - Individual: `gex`, `skew`, `surface`, `essvi`, `heston`
  - Index proxies: `SPX` -> `SPY x10`, `NDX` -> `QQQ x40`, `VIX` -> `VIXY`
- **Hyperliquid**: `~/skills_bot_ai/tools/hyperliquid_cli.py [candles|markets|funding|book] <COIN>`
  - Keep `xyz:` prefix for HIP-3 markets (e.g. `xyz:TSLA`).
- **Yahoo OHLCV & Realized Vol**: `~/skills_bot_ai/tools/yfinance_cli.py [ohlcv|quote] <SYM>`
- **Macro Regime Snapshot**: `~/skills_bot_ai/tools/macro_cli.py`
- **SQLite Read-Only Inspector**: `~/skills_bot_ai/tools/db_cli.py [list|schema|profile|query] <PATH>`

## Guardrails
- Never create or require `.env` files.
- Never fabricate prices, IV, OI, or timestamps; always respect data provenance (`indicative` vs `opra`).
- GEX is a call-positive/put-negative BSM convention (USD per 1% move), not observed dealer inventory.
