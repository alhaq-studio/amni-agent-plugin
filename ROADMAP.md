# AmniShield Ecosystem Global Roadmap

**Last Updated:** 2026-12-26

This document is the canonical cross-platform roadmap and baseline tracker for the **AmniShield** product suite (`AmniShield-Android`, `AmniShield-Desktop`, `AmniShield-Extension`, and `AmniShield-site`).

---

## 1. Current Repository Baselines

| Repository | Linux Path | Windows Path | Stack | Current Version | Key Engines & Contracts |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`AmniShield-Android`** | `/mnt/data/Dev/amnishield-cloud-sync` (active) / `/home/habib/PROJECTS/Amni/AmniShield-Android` (`main`) | `D:\Dev\amnishield-android` (worktree: `D:\Dev\amnishield-cloud-sync`) | Kotlin, Jetpack Compose, Material 3, Room/DataStore/EncryptedSharedPreferences | **`0.5`** (`feat/cloud-sync-v2-rules`, vc `148`, tag `v0.5`) | 4-tab pure-Compose shell, Accessibility pipeline (P0-P4, `UnsupportedBrowserGuard`), `DomainBlocklistEngine`, Always-On Shields, Unified Blocks Manager, `FocusHabitAdvisor`, `ReleaseStage` (`STABLE`/`BETA`/`PREVIEW`) + local-only Preview toggle, expanded `beta_feedback.md` templates, cert-pinned `api/`, `PolicySyncManager` + `SyncCryptoEngine` E2EE, Foojay removed, `dependenciesInfo` disabled, offline ECDSA P-256 |
| **`AmniShield-Desktop`** | `/home/habib/PROJECTS/Amni/AmniShield-Desktop` | `D:\Dev\amnishield-desktop` | Flutter `3.47.0` / Dart `3.13.0` + C# Windows service (`guardian-service/`) | `0.1.0+2026` | Native Linux/Windows/macOS UI, `ProcessBlockerService` (`taskkill` / `pkill` / `killall`), `GuardianHttpService` (`127.0.0.1:48192`), `CloudSyncService`, `AppUsageService`, offline ECDSA P-256 |
| **`AmniShield-Extension`** | `/mnt/data/Dev/amnishield-extension` (active, `9f929f2`) | `D:\Dev\amnishield-extension` | WXT `0.20`, React `19`, TypeScript `5.9`, Tailwind v4, MV3/MV2 | `2026.8.27` (`wxt.config.ts`: `0.3.1`) | `declarativeNetRequest` + content overlay (Phase E0/E1 clean-room rewrite planned), `matchKeyword()` (domain/path/wildcard/ReDoS-guarded regex), `guardianSync.ts` (`127.0.0.1:48192`), `cloudSync.ts` + WebCrypto E2EE, offline ECDSA P-256 (`dist/chrome-mv3`, `dist/firefox-mv2`) |
| **`AmniShield-site`** | `/mnt/data/Dev/amnishield-site` (active, `f1b9771`) | `D:\Dev\amnishield-site` | HTML / Vanilla CSS / JS + Supabase Edge Functions | Web Portal + Admin Hub | `app.amnishield.com` Sync Hub (`AmniSyncCrypto` E2EE, `PolicyPayload v2.1`, `.well-known/assetlinks.json` Cloudflare Access Bypass), 6-digit PIN pairing, Stripe Checkout (`stripe-checkout`, `stripe-webhook`), `generate-license`, `delete-account` |

---

## 2. Shared Cross-Platform Contracts

1. **Offline-First Licensing (ECDSA NIST P-256 / `SHA256withECDSA`)**:
   - Format: `Base64(PayloadJson).Base64(SignatureBytes)`.
   - Canonical Public Key (`version = 1`): `MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE7EFR1qxpfZTMeR52M1+04+tPb6ItmVmhPbRCIJYje3jtglTdBbcct+/xvc1D1NZtXuvSb4Egtdqm/EJ6H67fEA==`.
2. **Supabase Cloud Sync, Zero-Knowledge E2EE & Pairing (`https://jrgpmcomvibgklmvnxud.supabase.co`)**:
   - Unified `public.devices`, `public.vault`, and `public.sync_records` tables for atomic 6-digit PIN pairing (`create_pairing_session`, `claim_pairing_token`), heartbeats (`last_heartbeat`, `is_online`), and `PolicyPayload v2.1` E2EE sync (`v1:<iv_b64>:<ct_b64>` with AAD `<userId>:<recordKey>`) across `android`, `windows`, `linux`, `macos`, `extension`, and `app.amnishield.com`.
   - All clients MUST use the canonical `iat: 1783871424` anon key, enforce strict RLS isolation, show a mandatory `FORCE_REPLACE` vs `MERGE` warning modal with automatic pre-sync snapshot recovery, and respect Local / Private standalone lockdown.
3. **Local Companion HTTP API (`http://127.0.0.1:48192`)**:
   - Exposed by `AmniShield-Desktop` (`GuardianHttpService` and `GuardianService.cs`) for `AmniShield-Extension` (`guardianSync.ts`).
   - Endpoints: `GET /status`, `POST /update-domains`.
   - Security invariant: MUST validate `Origin` against an explicit allowlist (`chrome-extension://`, `moz-extension://`, `http://localhost`, `http://127.0.0.1`, `https://app.amnishield.com`, or empty `Origin`) and reject untrusted origins with HTTP `403`. Never use `Access-Control-Allow-Origin: *`.

---

## 3. Unified Ecosystem Roadmap

### Phase 1 (P0): Security, Sync & Core Correctness
- [x] **Android `v0.4.0`**: Unified Blocks Manager, Always-On Shields, `DomainBlocklistEngine`, redesigned Profile + Backup/Restore safeguards, and Zero-Emoji / flavor source verification.
- [x] **Android `v0.4.1` (`feat/cloud-sync-v2-rules`)**: `PolicyPayload v2.1` Zero-Knowledge E2EE sync, Local / Private UI lockdown, minimalist 6-step onboarding (Step 4 Account & Sync), Global Anti-Bypass Protection, GDPR Art. 17-compliant account deletion (Stripe auto-cancel / Play Store warning + explicit checkbox acknowledgement) aligned with the **2-tier Global Al-Haq Account (`account.alhaq.uk`) -> Isolated Per-App Sub-Profiles** architecture (app-scoped `delete-account` vs global `delete-alhaq-account`), and Google email-link consistency (verified 250/250 Playstore + 250/250 F-Droid + Universal compile).
- [ ] **Desktop HTTP API CORS Hardening**: Enforce strict `Origin` allowlist on `GuardianHttpService` (`127.0.0.1:48192`) matching `GuardianService.cs`.
- [ ] **Extension Cloud Sync Alignment**: Standardize `SUPABASE_ANON_KEY` in `cloudSync.ts`, wire `pollDualSync()` into `background.ts` alarms, and remove blocking `onBeforeNavigate` polling and `setInterval` loops.
- [ ] **Extension Keyword Matcher Fix**: Fix hyphenated domain word matching in `match.ts` so `tests/url-matcher.test.ts` passes 100%.

### Phase 2 (P1): Data Integrity & Feature Parity
- [ ] **Desktop Real Usage Data**: Remove `_seedDefaultDataIfEmpty()` from `AppUsageService` so fresh installs reflect actual device usage.
- [ ] **Extension DNR Scaling**: Raise dynamic DNR cap from `5,000` to `30,000` (and plan MV3 static `rule_resources` for full 80K+ Adult/Gambling packs).
- [ ] **Extension Offline ECDSA License UI**: Expose license key activation in Extension `Protection` settings wired to `src/lib/license.ts`.

### Phase 3 (P2): Documentation, Legal & Zero-Emoji Hygiene
- [ ] **Desktop Docs & Privacy Policy**: Update `README.md`, `docs/PRIVACY_POLICY.md`, and `docs/ROADMAP.md` for Flutter/`SharedPreferences`/Linux+Windows+macOS/port `48192`/Supabase Cloud Sync, and remove remaining emojis in docs.
- [ ] **Extension Docs & Privacy Policy**: Update `README.md` (`dist/chrome-mv3`), `PRIVACY_POLICY.md` (`support@alhaq.uk`, optional cloud & localhost sync disclosure), and remove emojis from test logs and CI workflow.
- [x] **Android Roadmap Heading**: Updated `ROADMAP.md` active milestone heading to `v0.5.x / v1.0`.

### Phase 4 (Future): Next Milestone (`v0.5.0` / `v1.0`)
- [ ] **Desktop Time Schedules & Mindful Challenges**: Port Extension/Android time-of-day schedules, keyword filters, and configurable challenge overlays to Desktop.
- [ ] **Desktop Password Recovery & Linux/macOS Managed Policies**: Add security-question recovery to Desktop and Chromium/Edge managed policy file enforcement on Linux/macOS.
- [ ] **Extension Standalone Packs**: Add standalone Gambling & Reels/Shorts shield toggles matching Android `v0.4.0`.

---

## 4. AmniQuest UX, Habit Science & Redesign Roadmap

Canonical research, read-only codebase UX audit, and template specifications live in:
- `/home/habib/PROJECTS/Amni/AmniQuest/docs/UX_HABIT_RESEARCH_AND_REDESIGN.md`
- `/home/habib/PROJECTS/Amni/AmniQuest/PROJECT.md` (Section 4)

### P0: Critical Bugs, Deep Links & Hygiene
- [x] **Notification & Boot Reliability**: Register `BootReceiver` + `RECEIVE_BOOT_COMPLETED` in `AndroidManifest.xml`; add `goAsync()`, unique `questId.hashCode()` PendingIntent/notification IDs, and `.setAutoCancel(true)` in `ReminderBroadcastReciever.kt`; handle `quest_id` in `MainActivity.onNewIntent` and synthesize `HomeScreen -> ViewQuest` back stack on cold launch; hoist `cancelReminder()` / `rescheduleAllReminders()` out of `scheduleReminder()` in `NotificationScheduler.kt`.
- [x] **Stats, HeatMap & DeepFocus Fixes**: Fix `calculateLongestStreak`, `calculateCurrentStreak` morning reset, `weeklyAverage`, and `deleteQuest()` by `id` in `BaseQuestStatsView.kt`; fix `HeatMapChart.kt` `endDate`, `(year, month)` grouping, reactive `Flow`, and `"null"` tooltip; key `DeepFocusQuestView.kt` prefs by `quest.id` and add pause/end-early escape.
- [x] **Policy, Copy & Soft-Lock Fixes**: Remove UTF-8 emojis and guilt copy from `assets/quest_guilt.txt`; remove hostile fraud copy in `CommonSetBaseQuest.kt`; add `"Skip for now"` on `NotificationPerm` (Android 13+ soft-lock) and fix `CalculateLifeStats.kt` haptic spam; replace `"Quest Phone"` branding in `LoginScreen.kt` / `SignUpScreen.kt`; stop striking through out-of-window incomplete quests.

### P1: Core UX, Tracking & Reminder Architecture
- [x] **Launcher Home & Navigation**: Expand `AmniDesignSystem.kt` (`AmniSemanticColors`, spacing, 48dp `AmniIconButton`, `AmniEmptyState`, `AmniBottomSheet`); switch `HomeScreenViewModel` to reactive `StateFlow` with `"+N more"`, 1-tap inline `SWIFT_MARK` check-off, and 1-tap Settings; migrate `AllQuestsDialog` / `HomeStudioDialog` / `SelectAppsDialog` to `AmniBottomSheet` and flatten `LauncherDialog`'s nested `NavHost`.
- [x] **Streamlined Onboarding & Setup**: Collapse 11-gate onboarding into 4 steps with Offline-First default and 1–3 starter quest seeding; replace deprecated `ClickableText` in `SetupTemplate.kt` and collapse Axis B Locking & Progression under `"Optional"`.
- [x] **Forgiving Tracking & Cue-Based Reminders**: Add rolling 30-day consistency + 1-day `"Never Miss Twice"` grace, remove `QUEST_EDITOR`/`QUEST_DELETER` shop gates, and build a local Reflection Journal History viewer; upgrade `GenerateQuestReminder.kt` for `startMinuteOfDay`/`endMinuteOfDay`/overnight/weekly scheduling, Quiet Hours, implementation-intention copy, and `Mark Done` / `Snooze 15m` actions.

### P2: Expanded Templates & Behavioral Polish
- [x] **Template Discovery & Starter Packs**: Rebalance `all.json` into 5 intent-ordered categories, add 12 upgraded/new templates with 2-minute versions and Salah/routine cues, add Starter Packs carousel, Featured section, and verification-mode filter chips.
- [x] **Behavioral & Islamic Psychology Polish**: Add 66-day automaticity progress; conditional Islamic-quest-only activation (when an Islamic quest is active, defaulting to universal secular framing otherwise) for *Tawbah* / Fresh Start recalibration card, optional 1-line *Niyyah* prompt, and *Khushu'/'Dhikr* unlock pause; inline "Shine" completion feedback; automatic reminder fading (>= 85% over 21 days); and Room migration for reflections + rich completion metadata in encrypted `BackupManager` snapshots.

---

## 5. Supporting Products & Distribution Status

- **`AmniHaze-Extention`**: Published (done, `v0.2.1`). Browser image/video moderation via TensorFlow.js (`AmniHaze - AI Visual Blur & Mask`, GitHub repo slug `alhaq-studio/amniblur-extention`, scripts `amngaze-content.js` / `amngaze-background.js`).
- **`AmniGaze-Android`** (`AmniGaze Content blocker`, current `com.amngaze` / target `com.alhaq.amni`, remote `amniblur-android`): **Active development** (`main` `980b052`, `v3.0` / `versionCode 3`, 35/35 unit tests, not yet published). Single-model `AccessibilityService.takeScreenshot()` (API 30+) + `WebViewModerationBridge` with unified 3-strike / 15-min lockout (`CURTAIN_SHIELD` & `HARD_EJECT`). See `AmniGaze-Android/docs/ROADMAP.md` for the merged Phase 0 -> Phase 4 plan (5-stream async logging, accuracy fixes, decoupled scoring & SafeSearch, WebView blur-first CSS, Anti-Bypass / Anti-Uninstall port, `playstore`/`fdroid` flavors, 16 KB alignment, R8, `com.alhaq.amni` rename).
- **`AmniGuard-FireWall`**: Future plan — **F-Droid only**. Google Play VPN publishing requires an organization/business developer account, so no Play Store release is planned.
- **`AmniSpace`**: Future design / version, not yet created. All current launcher, habit, focus, and reflection strategies stay in **`AmniQuest`**.

---

## 6. Cross-Ecosystem Beta/Preview Rollout & Claims Audit Plan

Canonical specification for rolling out **Release Stages (`STABLE` / `BETA` / `PREVIEW` vs. Developer-Gated)** and reviewing/fixing **all public and internal claims** across the entire Amni & Al-Haq ecosystem.

### 6.1 Scope (Full Ecosystem)
- **`AmniShield` Suite:** `AmniShield-Android` (stage badges, local Preview toggle, issue templates & docs implemented in working tree), `AmniShield-Desktop`, `AmniShield-Extension`, `AmniShield-site` (`amnishield.com`, `app.amnishield.com`).
- **Al-Haq Websites (`/home/habib/PROJECTS/ALHAQ`):** `Initiative-site`, `Studio-site`, `Al-Haq Hub` (plus verify `habibmukhlis.github.io` for any AmniShield/Amni references).
- **Master Plugin:** `amni-ecosystem` (`/home/habib/.agents/plugins/amni-ecosystem` — `AGENTS.md`, `ROADMAP.md`, `VERIFICATION.md`, `skills/marketing-growth/SKILL.md`, and any stale version/baseline tables).
- **Sibling Amni Apps:** `AmniGaze-Android`, `AmniHaze-Extention`, `AmniQuest`, `AmniGuard-FireWall`, `amni-browser`.

### 6.2 Claim Categories Under Audit
1. **FOSS & Licensing Claims:** GPL-3.0 / Apache-2.0 compliance, zero proprietary SDKs in `fdroid`, offline ECDSA NIST P-256 licensing claims, upstream fork attributions (`NOTICE`, `LICENSE`, `THIRD_PARTY_NOTICES.md`).
2. **Legal & Privacy Claims:** UK GDPR compliance, zero-telemetry / zero-account core guarantees, **local-only Preview toggle** wording (never registration, online opt-in, or auto-update channel), Privacy Policy / Terms / Refund / Google Play Data Safety parity.
3. **Feature Maturity & Docs Claims:** Accurate separation of **Stable**, **Beta** (`Advanced` / Smart Focus Insights & Diagnostics, `Cloud Connected` & `Sync & Pass`, `Anti-Uninstall`, `Anti-Bypass`), **Preview (Pre-Beta)** (local supporter toggle via `PremiumManager.isPremium()`), and **Developer-Gated** (Web Admin Console / Supervised Portal Guard — never presented as GA).
4. **Marketing, Store, Web Copy & ASO Claims:** Google Play (`en-GB`), F-Droid metadata, `AmniShield-site`, Al-Haq sites, READMEs, pricing/Supporter Pass messaging, and zero-emoji compliance.

### 6.3 Mandatory Multi-Agent Audit Protocol (Read-Only Wave -> Approval Gate -> Fix)
Execution **MUST** use **`swarm`**, **teamwork**, or **dedicated parallel subagents** (never a single ad-hoc pass):

- **Phase A — Read-Only Parallel Audit Wave (Zero File Edits):**
  - **`egm` (Elephant-Goldfish Model):** Run reviewer personas (`egm-codebase-details`, `egm-structural`, `egm-style`, `egm-comprehension`, `egm-synthesizer`) to detect code-vs-doc drift, unsupported claims, contradictory wording, and missing release-stage labels.
  - **`legal-data-hunter`:** Run `legal-research`, `legal-citations`, `legal-risk-assessment`, and `cross-border-comparison` to audit privacy, UK GDPR, consumer/refund, beta-software disclaimer, and licensing claims with verified inline URLs and severity × likelihood risk scores.
  - **`modern-web-guidance-plugin`:** Run `modern-web-guidance` and `chrome-extensions` reviews across `AmniShield-site`, Al-Haq sites, and browser extensions (`AmniShield-Extension`, `AmniHaze-Extention`) for accessibility, MV3 accuracy, security headers, and web claim parity.
  - **`marketing-growth` skill:** Audit ASO metadata, store copy, Supporter Pass messaging, READMEs, and `BETA` / local `PREVIEW` phrasing against `skills/marketing-growth/SKILL.md` (UK British English, zero emojis).
  - **`ip-cleanroom-audit` (companion where applicable):** Verify clean-room provenance and upstream fork license notices.
- **Hard Human-Approval Gate:** Consolidate all findings into a single deduplicated report with exact file/line evidence, severity, risk score, and proposed fix options. **STOP and obtain explicit user approval before modifying any repository or website file.**
- **Phase B — Approved Remediation & Verification:** Apply only user-approved edits via scoped parallel agents, keep unit/integration/workflow tests in sync, and verify every modified repo per `VERIFICATION.md` (`playstore` and `fdroid` run separately on Android; `npm`/analyze/test checks on Web, Extension, and Desktop).

### 6.4 Rollout Checklist
- [x] `AmniShield-Android` (working tree): `ReleaseStage`, `BetaBadge` / `PreviewBadge`, legacy XML badges, local Preview toggle (`PremiumManager.isPremium()`), expanded issue templates, `ErrorReportManager` metadata, docs updated (tests + `playstore` install + `fdroid` build verified; pending commit).
- [x] `amni-ecosystem`: Canonical rollout plan, plugin rules, `VERIFICATION.md` audit wave, and `marketing-growth` claim guardrails added.
- [ ] Run Phase A read-only multi-agent audit across **all** in-scope repos, Al-Haq sites, `AmniShield-site`, sibling Amni apps, and `amni-ecosystem`.
- [ ] Review consolidated findings report & approve exact fixes (FOSS, Legal, Docs, Feature Maturity, Marketing/Web/ASO).
- [ ] Execute Phase B approved fixes and re-verify every touched repository and site.
