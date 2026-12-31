---
name: stripe-payments
description: >-
  Official Stripe Payments & Billing Skill covering Stripe Checkout integration, subscription billing (Monthly & Annual),
  webhook handling via Supabase Edge Functions, customer portal management, price ID mapping, refund workflows,
  PCI DSS compliance, and offline ECDSA license key delivery. Activate this skill for payment and billing tasks.
version: 1.1.0
---

# Stripe Payments & Billing Skill

This skill defines payment integration architectures, subscription management, and webhook handling workflows for the Amni ecosystem.

---

## 1. Product & Pricing Architecture

### Active Subscription Tiers (Live Stripe `AmniShield Pro`)
- **Monthly Supporter Pass**: `$4.99 USD / month`
- **Annual Supporter Pass**: `$39.99 USD / year` (~33% discount)
- *(The legacy Lifetime tier has been retired and archived; checkout requests for Lifetime or `mode: "payment"` must return HTTP `400`.)*

---

## 2. Integration Flow (Supabase Edge Function + Stripe Checkout)

### 1. Checkout Session Creation (`supabase/functions/stripe-checkout/index.ts`)
```typescript
import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import Stripe from "npm:stripe@^14";

const stripe = new Stripe((Deno.env.get("STRIPE_SECRET_KEY") ?? "").trim(), {
  apiVersion: "2023-10-16",
});

// Validate explicit Origin allowlist, reject retired lifetime/one-time prices with HTTP 400,
// resolve live price IDs from env (STRIPE_AMNISHIELD_MONTHLY_PRICE_ID / STRIPE_AMNISHIELD_ANNUAL_PRICE_ID)
// or live Stripe product lookup, and verify line items + payment status in verify_session.
```

### 2. Webhook Handling (`supabase/functions/stripe-webhook/index.ts`)
- Verify `stripe-signature` header asynchronously using `await stripe.webhooks.constructEventAsync(...)`.
- Listen for `checkout.session.completed`, `invoice.payment_succeeded`, and subscription cancellation/update events.
- Generate ECDSA NIST P-256 (`version: 2`, `KEYRING[2]`) signed license keys upon payment success and persist via `service_role` (checking HTTP response status).

---

## 3. App Integration Guidelines
- On Android (`fdroid` / external flows), open Stripe Checkout URLs safely via `CustomTabsIntent` or system browser.
- Listen for deep-link return callbacks: `amnishield://activate?key={LICENSE_KEY}`.
- Store verified license state locally in `EncryptedSharedPreferences` (`SecureKeyStore.kt`) / DataStore.

---

## 4. Related Skills & Cross References

- **Official Stripe resources**: `stripe` plugin MCP tools (`search_stripe_documentation`, `stripe_api_read`) and [Stripe Docs](https://docs.stripe.com).
- **Official `supabase` skill** (plugin `supabase`): Edge Functions runtime, secrets, and deployment.
- **`security-compliance`**: Cryptographic ECDSA P-256 license signature creation and offline client validation.
- **`supabase-backend`**: Amni-specific Edge Functions, CORS allowlist, and user license table security.
