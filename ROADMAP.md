# AmniShield Ecosystem Global Roadmap

**Last Updated:** 2026-12-06

This document is the canonical cross-platform roadmap and baseline tracker for the **AmniShield** product suite (`AmniShield-Android`, `AmniShield-Desktop`, `AmniShield-Extension`, and `AmniShield-site`).

---

## 1. Current Repository Baselines

| Repository | Linux Path | Windows Path | Stack | Current Version | Key Engines & Contracts |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`AmniShield-Android`** | `/home/habib/PROJECTS/Amni/AmniShield-Android` | `D:\Dev\amnishield-android` (worktree: `D:\Dev\amnishield-cloud-sync`) | Kotlin, Jetpack Compose, Material 3, Room/DataStore/EncryptedSharedPreferences | `0.4.0` (`main`, vc 146) / `0.4.1` (`feat/cloud-sync-v2-rules`, vc 147) | Accessibility pipeline (P0-P4), `DomainBlocklistEngine` (64-bit FNV-1a over `adult_domains.gz` & `gambling_domains.gz`), Always-On Shields, Unified Blocks Manager, `PolicySyncManager` + `SyncCryptoEngine` E2EE, 6-step onboarding, Local/Private UI lockdown, offline ECDSA P-256 |
| **`AmniShield-Desktop`** | `/home/habib/PROJECTS/Amni/AmniShield-Desktop` | `D:\Dev\amnishield-desktop` | Flutter `3.47.0` / Dart `3.13.0` + C# Windows service (`guardian-service/`) | `0.1.0+2026` | Native Linux/Windows/macOS UI, `ProcessBlockerService` (`taskkill` / `pkill` / `killall`), `GuardianHttpService` (`127.0.0.1:48192`), `CloudSyncService`, `AppUsageService`, offline ECDSA P-256 |
| **`AmniShield-Extension`** | `/home/habib/PROJECTS/Amni/AmniShield-Extension` | `D:\Dev\amnishield-extension` | WXT `0.20`, React `19`, TypeScript `5.9`, Tailwind v4, MV3/MV2 | `2026.8.22` | `declarativeNetRequest` + content overlay (`overlay.ts`), `matchKeyword()` (domain/path/wildcard/ReDoS-guarded regex), `guardianSync.ts` (`127.0.0.1:48192`), `cloudSync.ts` + WebCrypto E2EE, offline ECDSA P-256 (`dist/chrome-mv3`, `dist/firefox-mv2`) |
| **`AmniShield-site`** | `/home/habib/PROJECTS/Amni/AmniShield-site` | `D:\Dev\amnishield-site` | HTML / Vanilla CSS / JS + Supabase Edge Functions | Web Portal + Admin Hub | `app.amnishield.com` Sync Hub (`AmniSyncCrypto` E2EE, `PolicyPayload v2.1`), 6-digit PIN pairing, Stripe Checkout (`stripe-checkout`, `stripe-webhook`), `generate-license`, `delete-account` |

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
- [x] **Android `v0.4.1` (`feat/cloud-sync-v2-rules`)**: `PolicyPayload v2.1` Zero-Knowledge E2EE sync, Local / Private UI lockdown, minimalist 6-step onboarding (Step 4 Account & Sync), Global Anti-Bypass Protection, paid-subscription account deletion block, and Google email-link consistency (verified 250/250 Playstore + 250/250 F-Droid + Universal compile).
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
- [ ] **Android Roadmap Heading**: Update `ROADMAP.md` active milestone heading to `v0.5.0 / v1.0`.

### Phase 4 (Future): Next Milestone (`v0.5.0` / `v1.0`)
- [ ] **Desktop Time Schedules & Mindful Challenges**: Port Extension/Android time-of-day schedules, keyword filters, and configurable challenge overlays to Desktop.
- [ ] **Desktop Password Recovery & Linux/macOS Managed Policies**: Add security-question recovery to Desktop and Chromium/Edge managed policy file enforcement on Linux/macOS.
- [ ] **Extension Standalone Packs**: Add standalone Gambling & Reels/Shorts shield toggles matching Android `v0.4.0`.
