---
name: supabase-backend
description: >-
  Official Supabase Backend Skill covering Amni-specific PostgreSQL schema contracts, Row Level Security (RLS)
  policies, Zero-Knowledge E2EE Vault & PolicyPayload v2.1 sync, 2-tier shared Al-Haq Account deletion,
  and Deno Edge Functions. Activate this skill for database, auth, and cloud backend tasks.
version: 1.3.0
---

# Supabase Backend Skill (Amni Ecosystem Contracts)

This skill defines **only** Amni-specific Supabase PostgreSQL, RLS, E2EE Sync, and Edge Function contracts across the Amni Product Family (`AmniShield`, `AmniGaze`, `AmniHaze`, and `AmniQuest`).

> [!NOTE]
> **Official Skill Companion:** For general Supabase usage (Auth, SDKs, CLI, Edge Functions runtime, Storage, Realtime, Cron/Queues, debugging, and Postgres schema/RLS/performance best practices), always consult the **official `supabase`** and **`supabase-postgres-best-practices`** skills alongside the official [Supabase Docs](https://supabase.com/docs) first. This file supplements them with Amni-specific contracts only.

All applications in the Amni Ecosystem share a single Supabase instance (`https://jrgpmcomvibgklmvnxud.supabase.co`).

---

## 1. Amni Schema & RLS Contracts

### 1. Shared Al-Haq Account & Per-App Sub-Profiles
- **`auth.users`**: Global Al-Haq Account identity shared across ecosystem apps.
- **`public.profiles`**: AmniShield profile and entitlement columns (`is_premium`, `license_key`, `stripe_customer_id`, `full_name`, `bio`, `daily_screen_time_goal_minutes`, `personal_sync_enabled`, `guardian_master_pin_hash`). Privileged fields (`is_premium`, `role`, `account_role`, `license_key`, `stripe_customer_id`) are protected by trigger `tr_protect_profile_privileged_fields` so only `service_role` can mutate them.
- **`amniquest.profiles`** (and `amniquest.*` tables): Isolated AmniQuest sub-profile schema (`Accept-Profile: amniquest`), purged via `amniquest.delete_my_amniquest_data`.

### 2. Licenses (`public.user_licenses` & `public.license_activations`)
```sql
CREATE TABLE IF NOT EXISTS public.user_licenses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    license_key TEXT UNIQUE NOT NULL,
    plan_type TEXT NOT NULL CHECK (plan_type IN ('monthly', 'annual')),
    status TEXT NOT NULL CHECK (status IN ('active', 'expired', 'cancelled')),
    expires_at TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.user_licenses ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own licenses" ON public.user_licenses
    FOR SELECT USING (auth.uid() = user_id);
```

### 3. Cross-Platform Paired Devices (`public.devices`)
Shared by `AmniShield-Android` (`PolicySyncManager.kt`), `AmniShield-Desktop` (`CloudSyncService`), `AmniShield-Extension` (`cloudSync.ts`), and `AmniShield-site` (`app.amnishield.com`):
- **Columns**: `id` (UUID), `owner_id` / `user_id` (UUID), `device_name` / `label` (TEXT), `platform` (`android | windows | linux | macos | extension`), `device_identifier` (TEXT), `pairing_token` (6-digit PIN, cleared to `null` once claimed), `pairing_token_expires_at` (TIMESTAMPTZ), `is_managed` (BOOLEAN), `sync_enabled` (BOOLEAN), `policy_payload` (JSONB `PolicyPayload v2.1`), `last_heartbeat` / `last_seen` / `last_seen_at` (TIMESTAMPTZ), `is_online` (BOOLEAN).
- **Mirror-Column Trigger**: `sync_devices_mirror_columns()` synchronises alias columns (`owner_id` <-> `user_id`, `device_name` <-> `label`, `last_heartbeat` -> `last_seen` / `last_seen_at`).
- **Atomic Pairing RPCs**: `create_pairing_session` (5-device quota `ERR_DEVICE_LIMIT_REACHED`) and `claim_pairing_token` (single-use atomic PIN consumption).
- **Canonical Anon Key**: All clients targeting `jrgpmcomvibgklmvnxud.supabase.co` MUST use the same active publishable `anon` JWT (`iat: 1783871424`).

### 4. Zero-Knowledge E2EE Vault (`public.vault` & `public.sync_records`)
- **`public.vault`**: Stores per-user PBKDF2-HMAC-SHA256 (`600,000` iterations) `salt_b64` and wrapped 256-bit DEK (`wrapped_dek` in `v1:<iv_b64>:<ct_b64>` format). Protected by strict `auth.uid() = user_id` RLS.
- **`public.sync_records`**: Stores encrypted cross-device records (`payload_ciphertext` strictly in `v1:<iv_b64>:<ct_b64>` AES-256-GCM format bound with AAD `<userId>:<recordKey>`). Cleartext JSON or `plain:`/`enc:` downgrade payloads MUST be rejected by clients.

### 5. 2-Tier Account Erasure Endpoints
- **App-Scoped Deletion (`POST /functions/v1/delete-account`)**: Purges all AmniShield `public.*` tables (`sync_records`, `vault`, `policies`, `sync_policies`, `device_profiles`, `devices`, `license_activations`, `community_access_requests`, `app_feedback`) and clears AmniShield columns on `public.profiles`. Checks sibling app schemas (`amniquest.profiles` via `Accept-Profile: amniquest`); deletes `auth.users` ONLY if no sibling app sub-profile exists, otherwise preserves `auth.users` and returns `globalAccountPreserved: true`.
- **Global Al-Haq Account Deletion (`POST /functions/v1/delete-alhaq-account`)**: Invoked from `account.alhaq.uk`; purges `amniquest` data (`amniquest.delete_my_amniquest_data`), all AmniShield `public.*` tables, and permanently deletes `auth.users`.
- **GDPR Art. 17 Compliance**: Clients MUST NOT hard-block account deletion on active paid subscriptions; show a billing warning, subscription-management deep link, and explicit acknowledgement checkbox + typed confirmation instead.

### 6. Canonical `PolicyPayload v2.1` Contract
Required top-level fields: `schema_version` (`2`), `schema_minor` (`1`), `payload_version` (`"2.1"`), `updated_at`, `strict_mode`, `allow_unblur`, `blocked_apps`, `named_block_lists`, `blocked_domains`, `blocked_keywords`, `blocked_categories`, `reel_blocker`, `focus_mode`, `schedules`, `launch_limits`, `unified_rules`, `always_on_shields`, `screen_time_limits`.
- Strip custom per-rule / shield PIN hashes before exporting `unified_rules` and `always_on_shields`, and reject plaintext `master_pin_hash` downgrades on import.

### 7. Storage Bucket (`profile`)
Avatar bucket (`profile`) enforces 5 MB limit and `image/jpeg`, `image/png`, `image/webp` MIME types with owner-scoped write RLS.

---

## 2. Offline-First & Edge Function Invariants

1. **Zero Egress for Guest / Standalone Users**: Sync workers MUST exit early (`Result.success()`) when `isAnonymous || userId.isBlank()` or Local / Private mode is active.
2. **Additive Guest-to-Account Linking**: Rebind local entities to `userId` without wiping local history; resolve numeric stats additively (`maxOf`) and collections by set union.
3. **Explicit CORS Allowlist**: All Edge Functions (`supabase/functions/<name>/index.ts`) MUST restrict `Access-Control-Allow-Origin` to the explicit allowlist (`https://amnishield.com`, `https://app.amnishield.com`, `https://alhaq.uk`, `https://account.alhaq.uk`) with `Vary: Origin` rather than `*`.
4. **No Swallowed DB Errors**: Always check `res.ok` on PostgREST `PATCH`/`DELETE` calls and return explicit HTTP `400`/`500` errors rather than silently succeeding.

---

## 3. Related Skills & Cross References
- **Official `supabase` skill** (plugin `supabase`): General Auth, Edge Functions, Storage, Realtime, CLI, MCP, and debugging.
- **Official `supabase-postgres-best-practices` skill** (plugin `supabase`): Postgres schema design, migrations, RLS policies, indexes, triggers, and query optimization.
- **Official docs**: [Supabase Documentation](https://supabase.com/docs) | [Supabase Auth & JWT Signing Keys](https://supabase.com/docs/guides/auth/signing-keys) | [Supabase Edge Functions](https://supabase.com/docs/guides/functions).
- **`stripe-payments`**: Stripe Checkout sessions, live price IDs, and webhook verification.
- **`security-compliance`**: RLS audit rules, ECDSA P-256 licensing, and JWT verification.
