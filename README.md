# Amni Ecosystem Master Agent Plugin (`amni-ecosystem`)

Official multi-platform agent plugin and developer framework for the **Amni Product Family** (`AmniShield`, `AmniBlur`, and `AmniQuest`), maintained by **Alhaq Studio** ([alhaq.uk](https://alhaq.uk)).

---

## 1. Overview

The `amni-ecosystem` plugin provides unified architectural standards, deterministic lifecycle guardrails, on-demand domain skills, and Model Context Protocol (MCP) servers across all AI coding assistants:
- **Canonical Roadmap**: See [ROADMAP.md](ROADMAP.md) for current baselines (`AmniShield-Android`, `AmniShield-Desktop`, `AmniShield-Extension`) and cross-platform milestones.
- **Canonical Design System**: See [DESIGN.md](DESIGN.md) for the shared **Amni Emerald Light/Dark** tokens, typography ramp, `AmniTokens` geometry, icon family spec, and customization boundary rules.
- **Google Antigravity IDE & CLI (`agy`)**
- **Anthropic Claude Code**
- **VS Code & GitHub Copilot Agent Plugins**
- **OpenAI Codex CLI & Cloud Agents**

---

## 2. Core Features

- **Multi-Manifest Standard**: Dual support via `plugin.json` (Google Antigravity) and `.claude-plugin/plugin.json` (Claude Code & VS Code Copilot).
- **Zero-Emoji Deterministic Gatekeeper**: Python hook inspecting in-memory edits and git commits to strictly prevent UTF-8 emojis in production code, UI, strings, comments, and logs.
- **Single-Source ViewModel Invariant**: Prevents duplicate ViewModels across Android flavor source sets (`src/playstore` and `src/fdroid`), preventing KSP duplicate class collisions.
- **Packaged Amni Skills**:
  - `android-local-ai-onnx`: SigLIP 2 zero-shot vision classification, SentencePiece C++ JNI, 16 KB page memory alignment, multi-precision tensor extraction, and WorkManager downloads.
  - `android-local-llm-dev`: On-device LiteRT / LiteRT-LM and Gemini Nano via Google AICore integration.
  - `android-fullstack-dev`: Modern Jetpack Compose, Material 3, Accessibility node inspection recycling, Shizuku integration, Room DB, and `PolicyPayload v2.1` E2EE cloud sync safeguards.
  - `security-compliance`: ECDSA NIST P-256 cryptographic offline licensing, zero-knowledge privacy auditing, ProGuard/R8 obfuscation.
  - `stripe-payments`: Stripe Checkout, subscription billing, and Supabase Edge Function webhook handlers.
  - `supabase-backend`: Edge Functions (Deno runtime), PostgreSQL modeling, `PolicyPayload v2.1` / `vault` / `sync_records` E2EE schemas, and Row Level Security (RLS).
  - `marketing-growth`: ASO, store copy, release notes, and community updates without emojis.
  - `ip-cleanroom-audit`: On-demand read-only swarm playbook for code/asset provenance, fork/license compliance, documentation parity, and double-verified Git history-cleanup planning.
- **Preconfigured MCP Tooling**: Prefixed server configurations for Supabase (`amni-supabase`), Stripe (`amni-stripe`), and Dart/Flutter (`amni-dart-mcp-server`).

---

## 3. Quick Installation

### Option A: One-Line Installer (Recommended for Team & Developers)

#### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/alhaq-studio/amni-agent-plugin/main/scripts/install.ps1 | iex
```

#### macOS & Linux (Bash)
```bash
curl -fsSL https://raw.githubusercontent.com/alhaq-studio/amni-agent-plugin/main/scripts/install.sh | bash
```

The script automatically clones or updates the canonical repository at `~/.agents/plugins/amni-ecosystem/`, links Antigravity's active plugin directory (`~/.gemini/config/plugins/amni-ecosystem`) to it via an NTFS Junction (Windows) or symlink (macOS/Linux) to prevent drift, and ensures `"amni-ecosystem": { "enabled": true }` is registered in `~/.gemini/config/config.json`.

---

### Option B: Manual Installation by Platform

#### 1. Google Antigravity (`agy` & IDE)
Antigravity loads plugins from `~/.gemini/config/plugins/<plugin-name>/` and enables them in `~/.gemini/config/config.json`. Link `~/.agents/plugins/amni-ecosystem` into `~/.gemini/config/plugins/amni-ecosystem`:

- **Windows (PowerShell, no Admin required)**:
  ```powershell
  New-Item -ItemType Junction -Path "$HOME\.gemini\config\plugins\amni-ecosystem" -Target "$HOME\.agents\plugins\amni-ecosystem"
  ```
- **Linux & macOS (Bash)**:
  ```bash
  ln -sfn "${HOME}/.agents/plugins/amni-ecosystem" "${HOME}/.gemini/config/plugins/amni-ecosystem"
  ```

Ensure `~/.gemini/config/config.json` enables the plugin:
```json
{
  "plugins": {
    "amni-ecosystem": {
      "enabled": true
    }
  }
}
```

#### 2. Anthropic Claude Code
Install the plugin directly using the Claude CLI:
```bash
claude plugin install alhaq-studio/amni-agent-plugin
```
Or symlink the folder into `~/.claude/plugins/amni-ecosystem`.

#### 3. VS Code & GitHub Copilot
Enable agent plugins in VS Code `settings.json`:
```json
{
  "chat.useAgentsMdFile": true,
  "chat.plugins.enabled": true,
  "github.copilot.chat.codeGeneration.useInstructionFiles": true
}
```
Clone or link the repository into `.vscode/agent-plugins/amni-ecosystem` or your user plugins folder.

---

## 4. MCP Server Setup

The plugin includes preconfigured MCP servers in `mcp_config.json` and `.claude-plugin/mcp.json`, prefixed with `amni-` to avoid colliding with standalone MCP servers.

### Supabase MCP Server (`amni-supabase`)
Connects to the official remote Streamable HTTP endpoint (`https://mcp.supabase.com/mcp`) for schema exploration, database migrations, and SQL execution. Authenticate via your MCP client's OAuth flow.

### Stripe MCP Server (`amni-stripe`)
Connects to the official remote Streamable HTTP endpoint (`https://mcp.stripe.com`) for Stripe API and billing workflows. Authenticate via your MCP client's OAuth flow.

### Dart / Flutter MCP Server (`amni-dart-mcp-server`)
Provides semantic Dart analysis and code fixes over stdio. Requires the Dart SDK to be present in your system `PATH`.

---

## 5. Wiring Repositories to the Central Plugin

To connect any project repository (e.g., `AmniQuest`, `AmniShield-Android`, `AmnHaze-Android`) to this central plugin, add a 40-line `AGENTS.md` and a `.agents/rules.json` file to the root of your project:

### `.agents/rules.json`
```json
{
  "inherits": [
    { "path": "~/.agents/plugins/amni-ecosystem/rules/AGENTS.md" }
  ]
}
```

### `AGENTS.md`
```markdown
# Project Guidelines

## Mandatory Skill & Rule Triggers
- BEFORE modifying JNI, CMake, ONNX, LiteRT -> MUST activate android-local-ai-onnx skill.
- BEFORE modifying playstore or fdroid source sets -> MUST check single-source ViewModel rule.
- BEFORE modifying ECDSA licensing or Supabase RLS -> MUST activate security-compliance skill.
```

---

## 6. Development & Verification

Run the built-in deterministic verification suite locally:

```bash
# Check zero emoji compliance across all files
python3 hooks/scripts/check_no_emojis.py .

# Verify single-source ViewModels
python3 hooks/scripts/verify_flavor_sources.py --stop-check
```

---

## 7. License

Licensed under the [Apache License, Version 2.0](LICENSE). Copyright 2026 Alhaq Studio (alhaq.uk).

