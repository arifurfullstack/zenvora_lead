# zenvora_lead — Zenvora Digital Marketplace & Payment Bridge

Standalone automotive lead marketplace storefront and Stripe checkout bridge microservice for **Zenvora Digital**, backed by self-hosted Supabase (`zenvora-supabase`).

## Local Development

```bash
# Storefront
npm ci
npm run dev

# Bridge microservice
cd bridge-service
npm ci
npm run dev
```

## Dokploy Environment Variables

Set the following runtime environment variables in Dokploy for the container:

- `VITE_SUPABASE_URL` — `https://zenvora-supabase-7ac4d0-2-25-150-87.sslip.io` (enable Let's Encrypt TLS in Dokploy)
- `VITE_SUPABASE_PUBLISHABLE_KEY` — Public `ANON_KEY` for `zenvora-supabase`
- `VITE_SUPABASE_PROJECT_ID` — `zenvora-supabase`
- `BRIDGE_BASE_URL` / `STOREFRONT_URL` — Public HTTPS origin for Zenvora Digital
- `BRIDGE_PROFILE` — Bridge profile key (`zenvora`)
- `GATEWAY_BRIDGE_SECRET` — Shared HMAC/API secret matching PGX Gateway backend
- `PGX_GATEWAY_URL` — `https://api.pgxgateway.com`
- `STRIPE_SECRET_KEY` / `STRIPE_WEBHOOK_SECRET` — Dedicated Stripe credentials for Zenvora Digital
