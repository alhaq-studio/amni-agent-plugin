# Amni Ecosystem Unified Instructions (`AGENTS.md`)

This baseline instruction file is the unified source of truth for the entire **Amni Product Family** across Google Antigravity, Anthropic Claude Code, OpenAI Codex, and GitHub Copilot.

---

## 1. Amni Product Family Ecosystem Matrix

### AmniShield Suite (App, Content & Distraction Blocking)
1. **`AmniShield-Android`** (Active Linux worktree: `/mnt/data/Dev/amnishield-cloud-sync`, stale `main` clone: `/home/habib/PROJECTS/Amni/AmniShield-Android` | Windows: `D:\Dev\amnishield-android`, `D:\Dev\amnishield-cloud-sync`):
   - Kotlin, Jetpack Compose, Material 3, Accessibility Service node inspection, synchronized hybrid persistence (`AmniShieldRuleDatabase.kt`, `AmniShieldDataStore.kt`, `SavedPreferencesLoader.kt`), isolated EncryptedSharedPreferences (`SecureKeyStore.kt`).
   - Presentation: Single 4-tab pure-Compose shell (`Insights`, `Shield`, `Focus`, `Settings`) hosted in `MainActivity.kt` via `AmniShieldAdaptiveApp.kt` (`mountAdaptiveComposeShell()`), with no global top app bar or navigation drawer (`TopAppBar` only on pushed child screens); `FragmentActivity.kt` remains a thin trampoline for remaining Fragment destinations via `FragmentDestination.kt`.
   - Blocker Pipeline Priority: P0: `AntiUninstallDetector` -> P1: `FocusModeBlocker` -> P2: `WebsiteBlockerDetector` -> P3: `AppBlocker` -> P4: `KeywordBlocker` (`UnsupportedBrowserGuard`) & `ReelBlocker` (`Channel.CONFLATED` on `Dispatchers.Default`).
   - Current Baseline: `feat/cloud-sync-v2-rules` / `main` HEAD `1cc675c` with working tree at **`0.5` / `versionCode 148`** (tag `v0.5`, `playstore` and `fdroid` flavors only; `universal` removed): Phases 0–5 complete + Batch 1/2/4/5 clean-room remediation (`CloudSyncPushService`, `UnsupportedBrowserGuard`, `DisplayTimeFormatter`, `FocusTimerNotificationController`, Jaccard `ReelDetectionEngine`, cert-pinned/tapjacking-hardened `api/`, Foojay removed, `dependenciesInfo` disabled, `release.yml` matches `v*.*`/`v*.*.*`, all 14 docs synced).
   - Core Features: App & URL blocker, keyword filter, focus mode ("Block Selected" default), Reels blocker, ECDSA licensing, diagnostic CrashLogger, on-device `FocusHabitAdvisor`, optional `PolicyPayload v2.1` E2EE bidirectional cloud sync with pre-sync snapshot recovery, isolated 3-cooldown security model (`PIN Reset Cooldown` / `Emergency Access Cooldown` / `Password Reset Cooldown`), `ResetPinChooserDialog` with dismissible countdown, compact `App Lock` dropdown (hides `Global PIN` when Global Anti-Bypass is off), single-window `AntiUninstallCooldownDialog`, and offline-by-default `JourneyAndFoundersScreen` (5-tap dev toggle removed).
   - Scope Boundaries: Screen visual content blocking / AI moderation belongs to `AmniGaze-Android` (and browser blurring to `AmniHaze-Extention`); VPN DNS packet sinkhole belongs to `AmniGuard-FireWall`.
2. **`AmniShield-Desktop`** (Linux: `/home/habib/PROJECTS/Amni/AmniShield-Desktop` | Windows: `D:\Dev\amnishield-desktop`):
   - Flutter (`3.47.0`) / Dart (`3.13.0`), `SharedPreferences` + JSON config export (`C:\ProgramData\AmnShield\config.json` on Windows), C# Windows Guardian service (`guardian-service/GuardianService.cs`).
   - Native Linux, Windows, and macOS support (`ProcessBlockerService` via `taskkill` / `pkill` / `killall`), `GuardianHttpService` (`127.0.0.1:48192` with strict `Origin` allowlist), `CloudSyncService` (6-digit PIN pairing, `PolicyPayload v2.1`), `AppUsageService`, offline ECDSA P-256 licensing.
   - Current Version: `0.1.0+2026`.
3. **`AmniShield-Extension`** (Active Linux copy: `/mnt/data/Dev/amnishield-extension` `9f929f2`, stale copy: `/home/habib/PROJECTS/Amni/AmniShield-Extension` `2f8dafa` | Windows: `D:\Dev\amnishield-extension`):
   - WXT `0.20`, React `19`, TypeScript `5.9`, Tailwind v4, WebExtensions MV3/MV2 (outputs to `dist/chrome-mv3` and `dist/firefox-mv2`).
   - Core Features: `declarativeNetRequest` + content overlay, `matchKeyword()` (domain/path/wildcard/ReDoS-guarded regex), active-tab usage tracking, `guardianSync.ts` (`127.0.0.1:48192`), `cloudSync.ts` (`PolicyPayload v2.1` + WebCrypto E2EE + Force Apply warning modal), offline ECDSA P-256 licensing.
   - Current Version: `package.json` `2026.8.27` (`wxt.config.ts` `0.3.1` — align during Phase E0/E1 clean-room rewrite).
4. **`AmniShield-site`** (Active Linux copy: `/mnt/data/Dev/amnishield-site` `f1b9771`, stale copy: `/home/habib/PROJECTS/Amni/AmniShield-site` `beeac53` | Windows: `D:\Dev\amnishield-site`):
   - Static HTML / Vanilla CSS / JS + Supabase Edge Functions (`stripe-checkout`, `stripe-webhook`, `generate-license`, `delete-account`).
   - Core Features: Web portal, pricing, Stripe checkout, user license management, unified Web Admin Console / Sync Hub (`app.amnishield.com`) with `PolicyPayload v2.1` + `AmniSyncCrypto` E2EE and 6-digit PIN pairing (`/.well-known/assetlinks.json` bypassed via Cloudflare Zero Trust Access for Play App Links verification).

### Visual Content Moderation Suite (`AmniGaze` / `AmniHaze`)
5. **`AmniGaze-Android`** (Linux: `/home/habib/PROJECTS/Amni/AmniGaze-Android`, remote `alhaq-studio/amniblur-android`, display name `AmniGaze Content blocker`, current `applicationId`: `com.amngaze`, target `applicationId`: `com.alhaq.amni`):
   - Status: **Active development** (`main` commit `980b052`, `versionName = "3.0"` / `versionCode = 3`, 35/35 unit tests passing; not yet published).
   - Kotlin, Jetpack Compose, Material 3, LiteRT (`litert:1.0.1`), `AccessibilityService.takeScreenshot()` (API 30+), full-screen Curtain Shield overlay (`BlurOverlayManager`), and in-app moderated `WebView` (`WebViewModerationBridge`).
   - Core Features: Single-model `nsfw_mobilenet_v2_140_224_quantized.tflite` (~4.8 MB) + `nsfw.txt` (79,962 lines), unified 3-strike / 5-min -> 15-min lockout (`CURTAIN_SHIELD` & `HARD_EJECT`), `isInAppBrowserVisible` WebView self-scan guard, PIN-gated core toggles (`Protection Mode` unlocked).
   - Known Gaps (tracked in `AmniGaze-Android/docs/ROADMAP.md`): 5-stream `ErrorReportManager` logging is uncommitted/partial; `GENDER_FILTER` fallback & `skinRatio` mismatch & in-memory WebView `StrikeLockoutManager()` & duplicate System-Wide `Detection Sensitivity` row; `ModerationModelType` dead entries and unused `com.google.mlkit:face-detection:16.1.7`; no `playstore`/`fdroid` flavors or `useLegacyPackaging = false` yet; 5 Anti-Bypass / Anti-Uninstall files staged uncompiled in `docs/security_port/` (`com.alhaq.amnishield.*`); 10 `.idea/*` files committed in `980b052`.
   - Terminology: Use **Anti-Bypass**, **Anti-Uninstall**, **Curtain Shield**, and **Hard Eject** (never `"Bulldog mode"`).
6. **`AmniHaze-Extention`** (Active Linux copy: `/home/habib/PROJECTS/Amni/AmniHaze-Extention` `de57798`, stale mirror: `/mnt/data/Dev/amniblur-extention` `b51a554`):
   - Status: **Published** (shipped / done).
   - JavaScript / Node.js, TensorFlow.js (WASM/WebGL), Manifest V3, Content Scripts.
   - Core Features: Real-time AI browser image & video frame moderation.

### Network Firewall & Desktop Browser
7. **`AmniGuard-FireWall`** (Linux: `/home/habib/PROJECTS/Amni/AmniGuard-FireWall`):
   - Status & Distribution: **Future plan — F-Droid only** (cannot publish a VPN app on Google Play without an organization/business developer account).
   - GPL-3.0 fork of `M66B/NetGuard`. Preserve `LICENSE`, Java copyright headers, and add explicit upstream attribution in `NOTICE` and `README.md`.
8. **`amni-browser`** (Linux: `/home/habib/PROJECTS/Amni/amni-browser`):
   - Apache-2.0 fork of `minbrowser/min`. Preserve `LICENSE.txt` and add explicit upstream attribution in `NOTICE` (Apache-2.0 §4(b)/(d)) and `README.md`.

### AmniQuest (Habit Gamification & Offline AI Verification)
9. **`AmniQuest`** (Linux: `/home/habib/PROJECTS/Amni/AmniQuest` | Windows: `D:\Dev\amniquest`):
   - Kotlin, Jetpack Compose, ONNX Runtime Mobile, SentencePiece C++ JNI, Room SQLite (GPL-3.0 fork of QuestPhone by Nethical — preserve honest GPL-3.0 attribution).
   - Core Features: Minimalist launcher, offline photo habit verification, zero-shot SigLIP 2 vision classification.
   - Ownership Boundary: All current launcher, habit, focus, and reflection strategies belong to `AmniQuest`. **`AmniSpace`** is a future design / version not yet created.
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
   - Maintain strict build flavor separation (`playstore` with GMS/Play Billing/FCM vs `fdroid` FOSS flavor strictly free of proprietary SDKs, using Stripe Checkout + offline ECDSA P-256 verification).
5. **Brand Consistency**:
   - The ecosystem brand is strictly "Amni" (with an "i": `AmniShield`, `AmniGaze`, `AmniHaze`, `AmniQuest`, `amni-ecosystem`).
   - Canonical visual, palette, typography, icon, and customization-boundary contract lives in `DESIGN.md` in this plugin (**Amni Emerald Light** `#22604E`/`#F3F1EB` & **Amni Emerald Dark** `#8ED5BC`/`#0F1412`).
6. **Cross-Platform Contracts, `PolicyPayload v2.1` E2EE & Account Safeguards**:
   - Canonical ecosystem roadmap lives in `ROADMAP.md` in this plugin.
   - Local companion HTTP API (`127.0.0.1:48192`) MUST enforce an explicit `Origin` allowlist (never `*`).
   - Supabase `public.devices`, `public.vault`, and `public.sync_records` across Android, Desktop, Extension, and Web Console MUST share the canonical `iat: 1783871424` anon key and enforce Zero-Knowledge E2EE (`v1:<iv_b64>:<ct_b64>` with AAD `<userId>:<recordKey>`); cleartext writes to `sync_records` are strictly forbidden.
   - Domain blocking (`blocked_domains`) and keyword filtering (`blocked_keywords`) MUST remain strictly isolated across serialization, database columns, and runtime enforcement.
   - All remote policy pull / force-apply workflows MUST display a prominent user warning dialog disclosing `FORCE_REPLACE` vs `MERGE`, capture an automated pre-sync local recovery snapshot prior to `FORCE_REPLACE`, and gate destructive sync / unlink / downgrade / account-delete operations behind Global Anti-Bypass Protection.
   - Local / Private (Offline Standalone) mode is the default: when active, cloud sync UI controls (`Sync Hub`, `Personal cloud sync`, Pull/Push actions) MUST be grayed out / disabled with zero background network calls.
   - Account deletion MUST follow the GDPR Art. 17-compliant flow (never hard-block deletion behind active billing): Stripe subscriptions MUST be auto-cancelled server-side during deletion, while Google Play subscriptions MUST display a prominent cancellation warning with an explicit checkbox acknowledgement before proceeding. Account identity follows the **2-tier Global Al-Haq Account (`account.alhaq.uk`) -> Isolated Per-App Sub-Profiles** architecture: app-scoped `delete-account` erases only that app's isolated sub-profile and synced data, whereas global `delete-alhaq-account` erases the root Al-Haq identity and all linked app sub-profiles. Google Account linking MUST continue to enforce email consistency against any existing signed-in / verified account email.
7. **Release Stages (`STABLE` / `BETA` / `PREVIEW` vs. Developer-Gated) & Local Preview Rule**:
   - Classify features honestly across UI, docs, web, and store copy: `STABLE` (production core), `BETA` (currently `Advanced` / Smart Focus Insights & Diagnostics, `Cloud Connected` & `Sync & Pass`, `Anti-Uninstall`, `Anti-Bypass` in `AmniShield-Android`), `PREVIEW` (pre-beta experiments behind a **strictly local** supporter toggle — never online registration, enrollment, telemetry opt-in, or an automatic update channel), and **Developer-Gated** (unfinished features like Web Admin Console / Supervised Portal Guard — never marketed as GA).

---

## 3. Mandatory Skill & Rule Triggers

- BEFORE modifying UI themes, colors, typography, launcher icons, or design-system primitives -> MUST align with `DESIGN.md` in this plugin.
- BEFORE modifying JNI, CMake, ONNX, LiteRT, or Tokenizers -> MUST activate `android-local-ai-onnx` or `android-local-llm-dev` skill.
- BEFORE modifying `playstore` or `fdroid` source sets -> MUST preserve the Single-Source ViewModel invariant (`app/src/main/` only; verified by `hooks/scripts/verify_flavor_sources.py`).
- BEFORE modifying ECDSA licensing, ProGuard, or Supabase RLS -> MUST activate `security-compliance` skill.
- BEFORE modifying Stripe subscriptions, checkout sessions, or webhooks -> MUST activate `stripe-payments` skill.
- BEFORE modifying Supabase Edge Functions, database migrations, or schemas -> MUST activate `supabase-backend` skill.
- BEFORE drafting store copy, release notes, changelogs, or ASO -> MUST activate `marketing-growth` skill.
- AFTER completing any feature or bug fix altering module structure -> MUST run `sync-docs` check on `ARCHITECTURE.md`.
- BEFORE releasing or finishing major feature/refactor work -> Consult `VERIFICATION.md` in this plugin and run the applicable checks for the target repository.
- WHEN auditing or updating cross-ecosystem claims (FOSS, licensing, legal/privacy, docs, feature maturity, marketing/web/ASO) across Amni repos, `AmniShield-site`, Al-Haq sites (`/home/habib/PROJECTS/ALHAQ`), or `amni-ecosystem` -> MUST follow `ROADMAP.md` Section 6 using **`swarm`**, **teamwork**, or **dedicated parallel subagents** combining `egm`, `legal-data-hunter`, `modern-web-guidance-plugin`, and `marketing-growth` in a **read-only audit wave first**, then STOP for explicit user approval before applying any fixes.
- **Official Companion Skills Rule**: Custom `amni-ecosystem` skills and agents document Amni-specific contracts only. Always pair them with official plugin skills/docs when present (e.g., official `supabase` + `supabase-postgres-best-practices` alongside `supabase-backend`; official `stripe` plugin/docs alongside `stripe-payments`; `android-intent-security` / `security-audit` / `privacy-by-design` alongside `security-compliance`; official `flutter-*` / `dart-*` / `cloudflare` skills).

---

## 4. Universal Engineering & Debugging Invariants

1. **Mandatory Pre-Refactor Baseline Audit (Phase-0 Rule)**: Audit target areas for unreferenced files, dead layouts/routes, unused flags, and duplicated surfaces before starting refactors or redesigns.
2. **Evidence Before Confidence**: Inspect actual source files, runtime logs, HTTP responses, or test outputs before diagnosing root causes or claiming completion.
3. **Reproduce Before Fixing**: Establish a concrete failing test or reproduction path before modifying production code for a bug fix.
4. **No Workarounds & Context-First Escalation**: Never hide unresolved issues by commenting out code, inserting fake fallback/demo data, or patching symptoms. When an issue cannot be fixed cleanly, requirements are unclear, or a fix requires a major architectural change, stop, gather full context, document the exact blocker/impact, and ask the user before proceeding.
5. **Deterministic Verification**: Enforce invariants via automated scripts/hooks (e.g., `verify_flavor_sources.py`), unit/UI tests, and separated flavor builds rather than passive prose rules alone.
6. **Clean-Room Reimplementation (Logic Only, Never Verbatim Copy)**: Studying existing open-source apps or documentation for architectural patterns, functional requirements, and ideas is permitted. **Never** copy verbatim source code, CSS, comments, UI copy, font binaries, or upstream brand/identifier names into Amni codebases. Always implement logic independently in Amni's own structure and vocabulary; where an external dependency, fork, or model weight is intentionally retained, preserve its license and credit it explicitly in `LICENSE` / `NOTICE` / `THIRD_PARTY_NOTICES.md`.
7. **Dual-OS Workspace Hygiene**: Keep active Git repositories on native OS filesystems (`ext4` on Linux, local SSD on Windows) synchronized via Git push/pull rather than building active workspaces on shared NTFS mounts.
8. **Keep Tests in Sync After Edits**: After modifying production code, always check whether affected unit, integration, or workflow simulation tests need updating, add/update coverage for changed behavior, and run the affected suite before finishing.

---

## 5. STRICT UNIVERSAL UI & CODE QUALITY RULE: NO EMOJIS IN CODE OR UI

1. **ZERO EMOJI POLICY**: Do NOT use UTF-8 emojis or emoji-based unicode characters anywhere in code, UI layouts, components, strings, comments, logs, or commit messages across ANY project type (Android, Web/React, Desktop, VS Code extensions, or CLI).
2. **USE PRODUCTION ICON LIBRARIES ONLY**:
   - **Web & React (TSX/JSX/HTML)**: Use Lucide React (`lucide-react`), Material UI Icons (`@mui/icons-material`), FontAwesome, or inline SVGs.
   - **Android (Kotlin/Compose/XML)**: Use Vector Drawables (`ic_*.xml`), Material Symbols, or Compose `ImageVector`.
   - **VS Code Extensions & Webviews**: Use official Codicons (`@vscode/codicons`) or inline SVGs.
   - **Desktop & CLI (Python/C++/Electron)**: Use standard UI icon fonts, native framework drawables, or clean plain-text tags (`[OK]`, `[INFO]`, `[FAIL]`, `[WARNING]`, `[ERROR]`).
3. **ACCESSIBILITY & STYLING COMPLIANCE**:
   - Icons must support theme-based color tinting (CSS variables, dynamic color, or vector tinting).
   - Icons must use explicit `aria-label` attributes or screen-reader descriptions instead of unicode strings.

---

## 6. Default Language Standard: UK British English

- All documentation, websites, store listings (`fastlane/metadata/android/en-GB/`), legal pages, and user-facing copy across the Amni ecosystem MUST default to **UK British English** (`en-GB`).
- Reference plugin: `https://github.com/alhaq-studio/amni-agent-plugin`.


