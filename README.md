# CodexSwitcher

A lightweight macOS menu-bar app for quickly switching between Codex (OpenAI CLI) API configurations. No API keys are hardcoded in the source code — they are stored locally on your machine.

## Features

- Lives in your menu bar (no dock icon)
- One-click switching between API endpoints
- Add / Edit / Delete configurations
- Updates `~/.codex/auth.json` and `~/.codex/config.toml` automatically
- Ships with empty presets for popular endpoints (you fill in your own keys)

## Requirements

- macOS 14+
- Swift 5.9+ (Xcode 15+)

## Build & Run

```bash
cd CodexSwitcher
swift build
swift run
```

Or open `Package.swift` directly in Xcode and press **Run**.

## Default Endpoints

The app comes with empty presets for the following endpoints. Open the app, right-click a preset, and paste in your API key:

| Name | Base URL |
|------|----------|
| aigateway.chat | `https://aigateway.chat` |
| openrouter.icu | `https://openrouter.icu` |
| quan2go | `https://capi.quan2go.com/openai` |
| jnm.lol | `https://www.jnm.lol/v1` |
| leishen-ai.cn | `https://leishen.leishen-ai.cn/v1` |

## How it works

When you click a configuration:

1. Writes the API key to `~/.codex/auth.json`
2. Replaces all `base_url` values in `~/.codex/config.toml` with the selected base URL

## Data Storage

Your custom configs and API keys are saved to:

```
~/Library/Application Support/CodexSwitcher/configs.json
```

No credentials are committed to the repository.

## License

MIT
