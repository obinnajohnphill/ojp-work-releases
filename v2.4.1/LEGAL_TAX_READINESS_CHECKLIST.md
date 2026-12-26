# OJP Applications Ltd — Independent Legal & Tax Review Readiness Checklist

Status: prepared 26 December 2026 for independent professional review. This is
an engineering evidence checklist, **not legal or tax advice**, and no policy
has been represented as independently reviewed.

## 1. Corporate, contracting and consumer terms

- [ ] Confirm registered entity details, trading names and contracting party on
      every EULA, Terms of Service and order form (OJP Applications Ltd).
- [ ] Independent review of OJP Work, OJP IDE and OJP AI Platform EULA/Terms,
      acceptable use, AI-output disclaimers, limitation of liability,
      indemnities, governing law and dispute resolution.
- [ ] Consumer distance-selling disclosures: digital content/service supply,
      cancellation/refund rights, renewal, price-change and cancellation
      mechanics for subscriptions in all 27 sales markets.
- [ ] Confirm free-tier and paid-tier feature descriptions remain accurate and
      do not imply unshipped capabilities (currently excluded: OJP-managed
      hosted inference, enterprise connectors, marketplace, server-side mobile
      execution).
- [ ] Review third-party trademark/branding usage (Qwen3, Qwen3-VL, BAAI
      BGE-M3/bge-reranker-v2-m3, Muse Glimmer, Muse Glimmer Usage Policy) and
      attribution/licence notices in product About screens and release assets.
- [ ] Review open-source licence obligations (Apache-2.0, MIT, Electron, Tauri,
      Rust crates, Python/JS dependencies) against shipped SBOMs and
      THIRD-PARTY-NOTICES files; confirm proprietary-source release boundaries
      (no GPL/LGPL incompatibility in distributed binaries).

## 2. Tax, billing and app-store commerce

- [ ] Confirm Stripe live-mode approval, merchant-of-record responsibilities,
      card-network and tax thresholds in each supported market; OJP Applications
      Ltd is not currently UK VAT registered and monitors thresholds.
- [ ] Verify 27-market local-currency prices and `currency_options` mapping in
      Stripe against published storefront prices, without changing live prices
      unless approved.
- [ ] Confirm live billing guard (`OJP_BILLING_ALLOW_LIVE=false`; production
      `/health` reports `live_payments_enabled=false` and
      `checkout_available=false`) remains in place until sign-off.
- [ ] Review VAT/sales-tax treatment of app-store purchases (Apple IAP, Google
      Play Billing) versus direct Stripe Checkout and invoices/refunds.
- [ ] Confirm no live charges, product-ID changes or price changes were made by
      the engineering remediation (none were made).
- [ ] Tax residency/permanent establishment, transfer pricing (if any) and
      record-keeping obligations.

## 3. Privacy, security and AI governance

- [ ] Review privacy notices and Data Processing Addenda for local-first and
      optional cloud flows: licensing service (`work-licensing.ojpapps.com`,
      Render Frankfurt), account/auth data, billing metadata, support email,
      app-store purchase validation, telemetry (none beyond stated analytics)
      and website analytics.
- [ ] Confirm lawful basis, retention, deletion/export flows and data-subject
      request procedures; ensure no customer data is used for model training.
- [ ] Document subprocessors and international transfers, including Vercel,
      Render, GitHub, Stripe, Apple, Google Play, and email provider when
      provisioned.
- [ ] AI transparency: OJP products disclose foundation provenance and that
      external providers are opt-in only; confirm appropriate disclosures for
      automated content, high-risk uses and any applicable EU AI Act/UK
      frameworks.
- [ ] Security review artefacts: threat model, vulnerability disclosure
      policy, incident response, dependency scanning, SBOMs (`sbom.spdx.json`,
      `sbom.cdx.json`), signed releases and update verification.
- [ ] Confirm no unverified claims of independent certification, zero trust,
      hosted sovereignty or production model accuracy are published.

## 4. Product-specific evidence to provide

- OJP Work 2.4.1 (desktop + Android/iOS 2.4.0): EULA, privacy policy, 27-market
  pricing, 2.3/2.4 migration preserving settings/subscriptions, mobile
  disclosures, store listings and review notes.
- OJP IDE 1.3.0: EULA, local-only AI defaults, optional external provider
  consent, licence activation/offline grace terms.
- OJP AI Platform 1.1.0/1.2.0: EULA, DPA/customer data processing, OCR/PDF
  processing, retention, matter/ethical-wall features (disabled by default),
  external provider opt-in conditions, optional vision/reranker licensing.
- OJP Model / registry 2026.12.26.2: model provenance/licence files,
  OJP-distributed foundation disclosures, experimental labels, no hosted model
  weights for 30B, measured-performance caveats.
- Website (ojpapps.com): published legal pages, cookie/analytics behaviour,
  claims matching verified capabilities, accessibility statement and contact.

## 5. Sign-off gates before enabling live paid flows

1. Legal review of EULA/Terms/privacy/refunds and consumer renewal flow.
2. Tax review of 27 markets, Stripe/IAP tax handling and invoice requirements.
3. Founder approval to flip `OJP_BILLING_ALLOW_LIVE=true` with production
   checkout smoke test and monitoring.
4. Confirmation that all published capability claims match released evidence.
