# Amni Ecosystem Unified Instructions (`AGENTS.md`)

This baseline instruction file is the unified source of truth for the entire **Amni Product Family** across Google Antigravity, Anthropic Claude Code, OpenAI Codex, and GitHub Copilot.

---

## 1. Amni Product Family Ecosystem Matrix

### AmniShield Suite (App, Content & Distraction Blocking)
1. **`AmniShield-Android`** (Linux: `/home/habib/PROJECTS/Amni/AmniShield-Android` | Windows: `D:\Dev\amnishield-android`, cloud-sync worktree: `D:\Dev\amnishield-cloud-sync`):
   - Kotlin, Jetpack Compose, Material 3, Accessibility Service node inspection, synchronized hybrid persistence (`AmniShieldRuleDatabase.kt`, `AmniShieldDataStore.kt`, `SavedPreferencesLoader.kt`), isolated EncryptedSharedPreferences (`SecureKeyStore.kt`).
   - Presentation: Dual-Host (`MainActivity.kt` 4 XML tabs + `FragmentActivity.kt` 18 sub-screens via `FragmentDestination.kt`) alongside pure-Compose adaptive shell `AmniShieldAdaptiveApp.kt` mounted via `mountAdaptiveComposeShell()`.
   - Blocker Pipeline Priority: P0: `AntiUninstallDetector` -> P1: `FocusModeBlocker` -> P2: `WebsiteBlockerDetector` -> P3: `AppBlocker` -> P4: `KeywordBlocker` & `ReelBlocker` (`Channel.CONFLATED` on `Dispatchers.Default`).
   - Current Baseline: `main` at `0.4.0 (2026.11.25)` / `versionCode 146` (Unified Blocks Manager, Always-On Shields, `DomainBlocklistEngine` offline 64-bit FNV-1a domain matching, redesigned M3 Profile + `ProfileBackupManager` + `RestoreBypassProtection`); `feat/cloud-sync-v2-rules` at `0.4.1` (`versionCode 147`, `PolicyPayload v2.1` Zero-Knowledge E2EE sync, Local / Private mode lockdown, 6-step minimalist onboarding with Step 4 Account & Sync, Global Anti-Bypass Protection, paid-subscription deletion block, and Google email-link consistency).
   - Core Features: App & URL blocker, keyword filter, focus mode ("Block Selected" default), Reels blocker, ECDSA licensing, diagnostic CrashLogger, optional `PolicyPayload v2.1` E2EE bidirectional cloud sync with pre-sync snapshot recovery.
   - Scope Boundaries: Screen visual blur/censoring belongs to `AmniBlur`; VPN DNS packet sinkhole belongs to `AmniGuardFirewall`.
2. **`AmniShield-Desktop`** (Linux: `/home/habib/PROJECTS/Amni/AmniShield-Desktop` | Windows: `D:\Dev\amnishield-desktop`):
   - Flutter (`3.47.0`) / Dart (`3.13.0`), `SharedPreferences` + JSON config export (`C:\ProgramData\AmnShield\config.json` on Windows), C# Windows Guardian service (`guardian-service/GuardianService.cs`).
   - Native Linux, Windows, and macOS support (`ProcessBlockerService` via `taskkill` / `pkill` / `killall`), `GuardianHttpService` (`127.0.0.1:48192` with strict `Origin` allowlist), `CloudSyncService` (6-digit PIN pairing, `PolicyPayload v2.1`), `AppUsageService`, offline ECDSA P-256 licensing.
   - Current Version: `0.1.0+2026`.
3. **`AmniShield-Extension`** (Linux: `/home/habib/PROJECTS/Amni/AmniShield-Extension` | Windows: `D:\Dev\amnishield-extension`):
   - WXT `0.20`, React `19`, TypeScript `5.9`, Tailwind v4, WebExtensions MV3/MV2 (outputs to `dist/chrome-mv3` and `dist/firefox-mv2`).
   - Core Features: `declarativeNetRequest` + content overlay (`overlay.ts`), `matchKeyword()` (domain/path/wildcard/ReDoS-guarded regex), active-tab usage tracking, `guardianSync.ts` (`127.0.0.1:48192`), `cloudSync.ts` (`PolicyPayload v2.1` + WebCrypto E2EE + Force Apply warning modal), offline ECDSA P-256 licensing.
   - Current Version: `2026.8.22`.
4. **`AmniShield-site`** (Linux: `/home/habib/PROJECTS/Amni/AmniShield-site` | Windows: `D:\Dev\amnishield-site`):
   - Static HTML / Vanilla CSS / JS + Supabase Edge Functions (`stripe-checkout`, `stripe-webhook`, `generate-license`, `delete-account`).
   - Core Features: Web portal, pricing, Stripe checkout, user license management, unified Web Admin Console / Sync Hub (`app.amnishield.com`) with `PolicyPayload v2.1` + `AmniSyncCrypto` E2EE and 6-digit PIN pairing.

### AmniBlur & AmniGaze Suite (AI Visual Content Moderation & Screen Censoring)
5. **`AmniBlur-Android`** (Linux: `/home/habib/PROJECTS/Amni/AmniBlur-Android` | Windows: `D:\Dev\amniblur-android`):
   - Kotlin, Jetpack Compose, LiteRT (TensorFlow Lite), MediaProjection API, System Service Overlay.
   - Core Features: Real-time on-device screen censoring (blur, mosaic, frosted glass) via TFLite vision models.
6. **`AmniBlur-Extention`** (Linux: `/home/habib/PROJECTS/Amni/AmniBlur-Extention` | Windows: `D:\Dev\amniblur-extention`):
   - JavaScript / Node.js, TensorFlow.js (WASM/WebGL), Manifest V3, Content Scripts.
   - Core Features: Real-time AI browser image & video frame moderation.

### AmniQuest (Habit Gamification & Offline AI Verification)
7. **`AmniQuest`** (Linux: `/home/habib/PROJECTS/Amni/AmniQuest` | Windows: `D:\Dev\amniquest`):
   - Kotlin, Jetpack Compose, ONNX Runtime Mobile, SentencePiece C++ JNI, Room SQLite.
   - Core Features: Minimalist launcher, offline photo habit verification, zero-shot SigLIP 2 vision classification.
   - UX, Habit-Science & Redesign Blueprint: `docs/UX_HABIT_RESEARCH_AND_REDESIGN.md` and `PROJECT.md` (Section 4), summarized in this plugin's `ROADMAP.md` (Section 4: P0/P1/P2).

---

## 2. Fundamental System Principles

1. **Zero-Knowledge & On-Device Processing**:
   - All visual content moderation (LiteRT on Android, TensorFlow.js in Browser Extension, ONNX Runtime in AmniQuest) MUST execute 100% locally on-device.
   - Zero personal data, telemetry, screen frames, or captured images are ever transmitted to remote servers.
2. **Cryptographic Offline-First Licensing**:
   - Pro/Supporter Pass features utilize offline cryptographic NIST P-256 ECDSA public key verification (`SHA256withECDSA`).
   - Users can activate their license key completely offline without requiring network connectivity.
3. **Open-Source Core + Supporter Pass Model**:
   - Core filtering and censoring remain 100% Free and Open-Source forever.
   - Supporter Passes (Monthly $4.99 / Annual $39.99) unlock optional cross-device cloud sync via Supabase.
4. **Store & FOSS Compliance**:
   - Maintain strict build flavor separation (`playstore` with GMS/Stripe checkout vs `fdroid` FOSS flavor strictly free of proprietary SDKs).
5. **Brand Consistency**:
   - The ecosystem brand is strictly "Amni" (with an "i": `AmniShield`, `AmniBlur`, `AmniQuest`, `amni-ecosystem`).
6. **Cross-Platform Contracts, `PolicyPayload v2.1` E2EE & Account Safeguards**:
   - Canonical ecosystem roadmap lives in `ROADMAP.md` in this plugin.
   - Local companion HTTP API (`127.0.0.1:48192`) MUST enforce an explicit `Origin` allowlist (never `*`).
   - Supabase `public.devices`, `public.vault`, and `public.sync_records` across Android, Desktop, Extension, and Web Console MUST share the canonical `iat: 1783871424` anon key and enforce Zero-Knowledge E2EE (`v1:<iv_b64>:<ct_b64>` with AAD `<userId>:<recordKey>`); cleartext writes to `sync_records` are strictly forbidden.
   - Domain blocking (`blocked_domains`) and keyword filtering (`blocked_keywords`) MUST remain strictly isolated across serialization, database columns, and runtime enforcement.
   - All remote policy pull / force-apply workflows MUST display a prominent user warning dialog disclosing `FORCE_REPLACE` vs `MERGE`, capture an automated pre-sync local recovery snapshot prior to `FORCE_REPLACE`, and gate destructive sync / unlink / downgrade / account-delete operations behind Global Anti-Bypass Protection.
   - Local / Private (Offline Standalone) mode is the default: when active, cloud sync UI controls (`Sync Hub`, `Personal cloud sync`, Pull/Push actions) MUST be grayed out / disabled with zero background network calls.
   - Account deletion MUST block users who hold an active paid subscription until they cancel first, and Google Account linking MUST enforce email consistency against any existing signed-in / verified account email.

---

## 3. Mandatory Skill & Rule Triggers

- BEFORE modifying JNI, CMake, ONNX, LiteRT, or Tokenizers -> MUST activate `android-local-ai-onnx` or `android-local-llm-dev` skill.
- BEFORE modifying `playstore`, `fdroid`, or `universal` source sets -> MUST preserve the Single-Source ViewModel invariant (`app/src/main/` only; verified by `hooks/scripts/verify_flavor_sources.py`).
- BEFORE modifying ECDSA licensing, ProGuard, or Supabase RLS -> MUST activate `security-compliance` skill.
- BEFORE modifying Stripe subscriptions, checkout sessions, or webhooks -> MUST activate `stripe-payments` skill.
- BEFORE modifying Supabase Edge Functions, database migrations, or schemas -> MUST activate `supabase-backend` skill.
- BEFORE drafting store copy, release notes, changelogs, or ASO -> MUST activate `marketing-growth` skill.
- AFTER completing any feature or bug fix altering module structure -> MUST run `sync-docs` check on `ARCHITECTURE.md`.

---

## 4. STRICT UNIVERSAL UI & CODE QUALITY RULE: NO EMOJIS IN CODE OR UI

1. **ZERO EMOJI POLICY**: Do NOT use UTF-8 emojis or emoji-based unicode characters anywhere in code, UI layouts, components, strings, comments, logs, or commit messages across ANY project type (Android, Web/React, Desktop, VS Code extensions, or CLI).
2. **USE PRODUCTION ICON LIBRARIES ONLY**:
   - **Web & React (TSX/JSX/HTML)**: Use Lucide React (`lucide-react`), Material UI Icons (`@mui/icons-material`), FontAwesome, or inline SVGs.
   - **Android (Kotlin/Compose/XML)**: Use Vector Drawables (`ic_*.xml`), Material Symbols, or Compose `ImageVector`.
   - **VS Code Extensions & Webviews**: Use official Codicons (`@vscode/codicons`) or inline SVGs.
   - **Desktop & CLI (Python/C++/Electron)**: Use standard UI icon fonts, native framework drawables, or clean plain-text tags (`[OK]`, `[INFO]`, `[FAIL]`, `[WARNING]`, `[ERROR]`).
3. **ACCESSIBILITY & STYLING COMPLIANCE**:
   - Icons must support theme-based color tinting (CSS variables, dynamic color, or vector tinting).
   - Icons must use explicit `aria-label` attributes or screen-reader descriptions instead of unicode strings.

