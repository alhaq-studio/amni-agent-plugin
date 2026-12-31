---
name: marketing-growth
description: >-
  Official Marketing & Growth Skill for AmniShield and Amni ecosystem. Covers App Store Optimization (ASO),
  Google Play Console strategy, F-Droid community listing, Product-Led Growth (PLG), privacy/wellness copy,
  supporter pass monetization messaging, and community updates (Reddit, Discord, Telegram, ProductHunt).
  Activate this skill when drafting release notes, marketing copy, or growth strategies.
version: 1.0.0
---

# Marketing & Growth Skill

This skill provides actionable strategies, copywriting frameworks, and growth playbooks for privacy, security, and digital wellness products in the Amni Product Family.

---

## 1. Core Positioning & Value Proposition

### 1. Taglines & Positioning
- **Primary Tagline**: *"AmniShield — Open-Source Digital Wellness, Privacy & Focus Protection"*
- **Core Promise**: 100% Free Core App Blocking, Keyword Filtering, and Focus Mode with zero data collection, backed by an optional Pro Supporter Pass for advanced cross-device cloud sync.
- **Key Differentiators**:
  - **Zero-Knowledge Privacy**: No tracking, no ads, offline processing.
  - **Smart Short-Video Blocker**: Seamlessly block addictive YouTube Shorts, Instagram Reels, Facebook Reels, and TikTok feeds.
  - **Cross-Platform Ecosystem**: Unified control across Android, Windows, Web, and Browser Extensions.

---

## 2. App Store Optimization (ASO) & Store Copy

### 1. Title & Short Description Guidelines
- **Title (30 Chars)**: `AmniShield: App & Reel Blocker`
- **Short Description (80 Chars)**: `Open-source app blocker, short video filter & focus mode. Stay focused & private.`

### 2. High-Converting Feature Bullets
```text
WHAT MAKES AMNISHIELD DIFFERENT?
- App & Website Blocker: Lock distracting apps & websites with scheduled focus sessions.
- Reels & Shorts Filter: Block short-form addictive video feeds on YouTube, Instagram, & TikTok.
- Passcode & Anti-Uninstall Protection: Keep your commitment strict with PIN enforcement.
- 100% Offline & Private: No account required for core filtering. Your data stays on your device.
- Cross-Device Cloud Sync: Sync your focus rules seamlessly between Android, Windows, & Web.
```

---

## 3. Community Engagement & Release Communication

### 1. Release Notes Framework
Every release post should follow this structure:
1. **Headline**: Version number & headline feature highlight.
2. **Major Improvements**: Clean bullet points describing user-visible fixes/features with plain-text status tags ([NEW], [IMPROVED], [FIXED]).
3. **Core Philosophy Reminder**: Reinforce 100% free open-source core commitment.
4. **Call to Action**: Direct links to Google Play, GitHub Releases, and F-Droid.

### 2. Community Channels & Outreach
- **Reddit**: `/r/digitalwellness`, `/r/androidapps`, `/r/selfimprovement`, `/r/privacy`.
- **F-Droid & FOSS Forums**: Highlight zero-GMS decoupled architecture and offline ECDSA licensing.
- **ProductHunt / HackerNews**: Position as privacy-first alternative to predatory subscription blockers.

---

## 4. Release Stage & Honest Claims Guardrails

Before drafting or updating store copy, web pages (`AmniShield-site`, Al-Haq sites), READMEs, or release notes, verify every claim against `ROADMAP.md` Section 6 and the actual codebase:

1. **Label Maturity Honestly:**
   - **Stable:** Core app/website/keyword/Reels blocking, focus timer, usage tracking, offline ECDSA licensing.
   - **Beta (`BETA`):** Currently `Advanced` (Smart Focus Insights / Focus Advisor cards & Diagnostics), `Cloud Connected` & `Sync & Pass`, `Anti-Uninstall`, and `Anti-Bypass` on `AmniShield-Android`. Never describe Beta features as bulletproof or GA.
   - **Preview (`PREVIEW` — Pre-Beta):** Behind a **local** feature-enabler toggle for Paid Pro, Verified Founders, and Community/Compassionate Access supporters. Always describe it as a **local switch for unstable bundled features** — never as registration, enrollment, online opt-in, or an automatic update channel.
   - **Developer-Gated:** Unfinished surfaces (e.g., Web Admin Console / Supervised Portal Guard) must never be advertised as generally available.
2. **FOSS, Legal & Privacy Parity:** Match claims across Play Store (`en-GB`), F-Droid, GitHub, `AmniShield-site`, and Al-Haq sites (GPL-3.0 / Apache-2.0 notices, zero-proprietary-SDKs in `fdroid`, UK GDPR, zero telemetry, accurate pricing/refund wording).
3. **Ecosystem Claims Audit Gate:** For cross-repo/site copy or claims audits, execute the read-only multi-agent wave (`egm`, `legal-data-hunter`, `modern-web-guidance-plugin`, `marketing-growth` via `swarm`/teamwork/subagents) and **wait for explicit user approval** before editing public claims.
4. **Language & Hygiene:** Default to **UK British English** (`en-GB`) and enforce the **Zero Emoji Policy** (use plain-text tags `[NEW]`, `[IMPROVED]`, `[FIXED]`, `[BETA]`, `[PREVIEW]` or production icons).

