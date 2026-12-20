---
name: ip-cleanroom-audit
description: >-
  On-demand multi-agent swarm playbook for read-only IP, clean-room code-logic provenance,
  fork/license compliance, documentation parity, and double-verified Git history-cleanup audits.
  Activate ONLY when explicitly asked to audit code lineage, clean-room rewrites, licenses,
  BRANDING/NOTICE files, documentation drift, or Git history cleanup across repositories.
version: 1.0.0
---

# IP, Clean-Room & History Audit Swarm Playbook

Use this on-demand playbook when the user requests a deep provenance, license-compliance, documentation-parity, or Git history-cleanup audit. **All workers run strictly read-only** (`workspace: "inherit"`), never modify files or Git history, and never print secret values.

---

## 1. Core Classification Rules

Never classify code by filename alone or trust `git log` initial commits blindly:

1. **`VERBATIM_COPY`**: Logic, comments, quirks, or binary hashes (verify fonts/models/assets via `sha256sum`) match an upstream source with only package/brand renames. Also check whether the file has **zero callers** (delete instead of rewriting).
2. **`DERIVED_MODIFIED`**: Shares a structural ancestor, constants, quirks, or skeleton with an upstream source even if heavily expanded. Preserve honest GPL/Apache/MIT attribution until fully rewritten from functional specs only.
3. **`SAME_NAME_DIFFERENT_LOGIC`**: Only class/file name or standard platform boilerplate overlaps. No rewrite required.
4. **`ORIGINAL`**: Independently authored code with no upstream skeleton overlap. Do NOT rewrite.

---

## 2. Reusable Read-Only Swarm Roles

Spawn only the roles needed for the user's request (2–3 workers per pass to manage quota cleanly):

### Role A — `audit-logic` (Deep Code & Asset Provenance)
- Compare actual control flow, constants, comments, bugs, XML IDs, and `sha256sum` of fonts/ML weights/bundled JS against reference codebases and early Git commits (`git log --diff-filter=A`).
- Check **all callers** (`grep -rn`) so dead verbatim files are marked `DELETE` rather than `REWRITE`.
- Report file path, line range, verdict (`VERBATIM_COPY` / `DERIVED_MODIFIED` / `SAME_NAME_DIFFERENT_LOGIC` / `ORIGINAL`), concrete evidence, and exact replacement boundary.

### Role B — `audit-docs-legal` (Documentation, Store & License Parity)
- Split docs across focused slices: core engineering docs (`ARCHITECTURE.md`, `README.md`, `CHANGELOG.md`, `ROADMAP.md`, `BRANDING.md`), legal/store docs (`PRIVACY_POLICY.md`, `TERMS_OF_SERVICE.md`, `FDROID_PUBLISHING_GUIDE.md`, `FEATURE_GATES.md`, `LICENSE`, `NOTICE`), and contributor/CI/Fastlane guides (`.github/`, `docs/`, `fastlane/`).
- Cross-check claims against live manifests, Gradle/package configs, CI tag triggers, assets, and source code (flag `[CRITICAL]`, `[DRIFT]`, `[BROKEN_LINK]`, `[MISSING]`, `[EMOJI]`).
- Verify `BRANDING.md` separates code license from brand identity without claiming unregistered trademarks (`®`/`™`).

### Role C — `audit-ecosystem-forks` (Multi-Repo Mirror & Fork Audit)
- Compare mirror directories to identify the single active/newest copy before any edits.
- Inspect `git remote -v`, oldest commits, `LICENSE`, `NOTICE`, `THIRD_PARTY_NOTICES.md`, third-party ML/library licenses, brand naming drift, and tracked secret filenames (never print secret values).
- Separate **original repos** (missing root `LICENSE`/`BRANDING.md`) from **true forks** (must preserve GPL/Apache/MIT license headers and add `NOTICE` + README attribution).

### Role D — `hist-planner` + Independent `hist-verifier` (2-Stage History Gate)
- **Stage 1 (`hist-planner`):** Inventory branches, tags, commit counts, historical upstream/secret-named paths, available tools (`git-filter-repo`, `bfg`, `gh`), disk headroom, and any still-present `DERIVED_MODIFIED` files. Compare **Option A (preserve history + clean attribution)** vs **Option B (mirror backup + post-rewrite clean orphan cutover)**.
- **Stage 2 (`hist-verifier`):** Independently re-check **every** factual claim from Stage 1 directly against disk (`ls`, `git status`, `git log`, `git ls-files`), flag misread deletions/false positives/public-vs-private cert distinctions, and verify GPL-3.0/Apache-2.0 legal compliance, F-Droid/Play Store/CI tag impacts, and rollback safety.

---

## 3. Mandatory Safety & Storage Gates

- **Never rewrite Git history** while `DERIVED_MODIFIED` code remains shipped under copyleft/upstream obligations, over an uncommitted working tree, or without a verified offline `git clone --mirror` backup on native storage (`ext4` on Linux / local SSD on Windows) and explicit user approval.
- **Never commit internal audit reports** containing local paths or sensitive findings into public repos; place private findings in `docs/*.local.md` and add the path to `.git/info/exclude`.
- **Never erase true-fork history or upstream attribution** on GPL-3.0 / Apache-2.0 forks.
- **Zero-Emoji & Evidence Rules:** Zero UTF-8 emojis anywhere; verify every finding directly against disk/logs/hashes before reporting completion.
