# Amni Ecosystem Verification Framework (`VERIFICATION.md`)

Canonical verification reference for all Amni Product Family repositories (`AmniShield`, `AmniGaze`, `AmniHaze`, `AmniQuest`, `AmniGuard-FireWall`, `amni-browser`). Adapted from the Pre-Production / Deploy / Release / Post-Release testing taxonomy to fit **local-first, zero-knowledge** software.

## 1. Selection Rule

Do **not** blindly run every item in this catalog on every repo. Before shipping a feature or release, select the checks that apply to the project's architecture and respect these invariants:

- **Zero-Knowledge First**: Never add remote telemetry, real user monitoring (RUM), request teeing, or cloud crash reporting that leaks user data or screen content.
- **Deterministic Before Prose**: Prefer automated scripts, unit tests, lint rules, and CI gates over manual checklists.
- **Proportional Effort**: Small UI edits need compile + screenshot + affected tests; architectural, crypto, or blocking-engine changes need full unit, integration, lint, and multi-flavor verification.

---

## 2. Verification Matrix by Stage

### Pre-Production
| Practice | Status | Where / How to Apply |
| :--- | :--- | :--- |
| **Unit tests** | Required | JUnit (Android), `flutter test` (Desktop), Vitest/Jest (Extension/Web). Cover business logic, blockers, date/usage math, crypto licensing. |
| **Component / UI tests** | Recommended | Compose UI tests (`createComposeRule`), widget tests (Flutter), React Testing Library (Extension/Web). |
| **Static analysis & Lint** | Required | `lintPlaystoreDebug` / `lintVital`, `dart analyze`, `eslint` / `tsc --noEmit`, plus plugin hooks (`check_no_emojis.py`, `verify_flavor_sources.py`). |
| **Functional / Acceptance tests** | Required | End-to-end verification of core user flows (blocking, focus timer, sync E2EE, offline license activation). |
| **Regression tests** | Required | Add a failing reproduction test before fixing any bug (reproduce-before-fix rule). |
| **Smoke tests** | Required | Install debug build, launch main tabs, verify zero crash and core service binding. |
| **UI/UX & Usability tests** | Recommended | Capture screenshots of modified screens on a real device/emulator; check edge-to-edge `WindowInsets`, overflow, truncation, Amni Emerald contrast, and task clarity. |
| **Coverage tests** | Selective | Track coverage on core engines (blockers, usage calculators, crypto, sync serialization). |
| **Performance / Benchmark tests** | Selective | AccessibilityService node traversal latency, ONNX/LiteRT inference time, frame jank on scrolling lists. |
| **Threat modeling** | Required (security changes) | Review ECDSA P-256 licensing, Supabase RLS, E2EE AAD binding, `Origin` allowlist on `127.0.0.1:48192`, and Anti-Bypass paths. |
| **Penetration / Fuzz / Property-based tests** | Selective | Apply to URL/regex keyword matchers (ReDoS guards), license parsers, and sync payload decoders. |
| **Formal verification / Mutation tests** | Skip (unless critical) | Overkill for general UI/app work; reserve for cryptographic primitives if ever custom-authored. |
| **Contract tests** | Required (cross-repo) | Validate `PolicyPayload v2.1` schema parity across Android, Desktop, Extension, and Web Console. |

### Deploy
| Practice | Status | Where / How to Apply |
| :--- | :--- | :--- |
| **Integration tests** | Required | Accessibility + Room/DataStore/SharedPreferences persistence, `CloudSync` round-trips, local HTTP companion API. |
| **Config / Flavor tests** | Required | Build and verify **all** flavors/targets: `playstore` vs `fdroid` (Android), Chrome MV3 vs Firefox MV2 (Extension), Windows/Linux/macOS (Desktop). |
| **Soak / Battery tests** | Selective | Background services (AccessibilityService, MediaProjection/LiteRT, VPN firewall) for memory leaks, binder stalls, and wake-lock drain. |
| **Tap compare / Shadowing / Load tests** | Skip (client apps) | Apply only to backend Edge Functions (`stripe-webhook`, `generate-license`) or high-throughput APIs. |

### Release
| Practice | Status | Where / How to Apply |
| :--- | :--- | :--- |
| **Canarying / Staged rollouts** | Recommended | Play Store staged rollout (10% -> 50% -> 100%) and beta tracks before general availability. |
| **Feature flagging** | Local only | Gate incomplete features behind local compile/config flags; no remote flag beacons that compromise privacy. |
| **Monitoring / Traffic shaping / Remote exception tracking** | Skip (zero-knowledge) | Do not integrate third-party crash/analytics SDKs (Firebase Crashlytics, Sentry, etc.) in core/FOSS builds. |

### Post-Release
| Practice | Status | Where / How to Apply |
| :--- | :--- | :--- |
| **Local Logs / Events** | Required | Rolling on-device `CrashLogger` / `ErrorReportManager` with regex PII sanitization and user-initiated export. |
| **On-device Profiling** | Selective | Android Studio Profiler / Macrobenchmark for CPU, memory, and battery regressions. |
| **Dynamic exploration** | Selective | Manual/monkey exploratory testing on edge cases (split-screen, rotation, offline/online toggles, permission revocation). |
| **Auditing** | Required (releases) | Clean-room IP/license audit, `play-policy-insights`, FOSS dependency check (`fdroid` zero-proprietary-SDKs). For ecosystem-wide claims audits (FOSS, legal, docs, feature maturity, web/marketing), run the read-only multi-agent wave in `ROADMAP.md` Section 6 (`egm`, `legal-data-hunter`, `modern-web-guidance-plugin`, `marketing-growth` via `swarm`/teamwork/subagents) with a **mandatory user-approval gate before edits**. |
| **Monitoring / Teeing / A/B tests / Tracing / Real user monitoring / Chaos testing / Oncall experience** | Skip (client apps) | Designed for multi-tenant server fleets; incompatible with Amni's local-first, zero-telemetry architecture. |

---

## 3. Baseline Commands by Platform

- **AmniShield-Android** (and other Android repos):
  - Unit tests: `./gradlew :app:testPlaystoreDebugUnitTest`
  - Lint: `./gradlew :app:lintPlaystoreDebug`
  - FOSS flavor build (run **separately** — never combine `playstore` and `fdroid` in one `./gradlew` invocation, because `isFdroidBuild` skips `playstore-dependencies.gradle.kts` whenever any task name contains `fdroid`): `./gradlew :app:assembleFdroidDebug`
- **AmniShield-Desktop (Flutter)**:
  - `flutter analyze && flutter test`
- **AmniShield-Extension / Web**:
  - `npm run lint && npm test && npm run build`
