# OJP Work Legal Review Package (DRAFT — NOT APPROVED)

**Status:** draft package for founder and legal review. **Not legally approved. Do not publish as final terms, advertise as legally reviewed, or rely on it as legal advice.**  
**Prepared:** 24 December 2026  
**Product:** OJP Work 0.9.0 (macOS, Windows, Linux)  
**Company:** OJP Applications Ltd, company number 12530029, registered office 5 Frederick Beech Grove, Priorslee, Telford, Shropshire, TF2 9YH, England.  
**Support contact:** hello@ojpapps.com

## Purpose

This package consolidates the proposed consumer and commercial terms for OJP Work ahead of launch approval. It covers terms of service, EULA, privacy, subscription terms, cancellation, refunds, acceptable use, AI content limitations, local/cloud data, third-party model disclosure, support and licence activation/revocation. It was reviewed against, and adapted from where appropriate, the existing OJP IDE and OJP AI Platform policy pages; those policies were **not assumed to apply automatically** to OJP Work. It aligns with the website drafts marked **Proposed for review** at:

- `https://ojpapps.com/ojp-work/terms`
- `https://ojpapps.com/ojp-work/eula`
- `https://ojpapps.com/ojp-work/privacy`
- `https://ojpapps.com/ojp-work/refunds`

The website pages remain marked proposed for founder/legal review. Nothing in this package is a representation that the policies have been legally approved.

## Documents in this package

| Document | Coverage |
| --- | --- |
| [EULA.md] (in source repository `legal/EULA.md`) | Licence grant, restrictions, activation/offline verification/revocation, updates, acceptable use, IP, third-party components, AI outputs, liability, governing law |
| [TERMS_OF_SERVICE.md] (in source repository `legal/TERMS_OF_SERVICE.md`) | Account, plans and approved pricing, Stripe billing, cancellation/refunds, support, updates, third-party services, liability, termination, consumer rights |
| [PRIVACY_NOTICE.md] (in source repository `legal/PRIVACY_NOTICE.md`) | Local-first storage and platform paths, OS credential storage, network transmissions, account/licensing data, Stripe, Google Workspace email, retention, rights, international transfers, cookies |
| [ACCEPTABLE_USE_AND_AI_DISCLOSURE.md] (in source repository `legal/ACCEPTABLE_USE_AND_AI_DISCLOSURE.md`) | Acceptable use, AI content limitations, local vs cloud data, third-party model/provider disclosure, OJP Model experimental status, human review and backups |
| [SUBSCRIPTION_AND_SUPPORT_POLICY.md] (in source repository `legal/SUBSCRIPTION_AND_SUPPORT_POLICY.md`) | Approved pricing, billing intervals, tax status, cancellation steps, statutory rights, refunds, support, licence activation/expiry/revocation/offline grace |
| [REVIEW_CHECKLIST.md] (in source repository `legal/REVIEW_CHECKLIST.md`) | Founder/legal approval gates, open items and publication controls |

## Approved commercial facts referenced (do not drift without owner approval)

- Plans: Community **£0**; Professional **£19.99/month or £199.99/year**; Business **£39.99/month or £399.99/year**; Enterprise **custom by enquiry** (GBP).
- OJP Applications Ltd is **not currently UK VAT registered**; approved configuration displays no VAT added, no VAT lines/VAT number, Stripe `tax_behavior=unspecified`, automatic tax and tax-ID collection disabled. Sales are currently restricted to **GB** pending international digital-services tax review.
- Paid features: Professional and Business are self-serve through the OJP Work app using Stripe Checkout/Customer Portal; no payment is taken by merely downloading the app or visiting the website.
- Production licensing service: `https://work-licensing.ojpapps.com`; staging: `https://work-licensing-staging.ojpapps.com`. The desktop app embeds the production Ed25519 public key; private signing keys and Stripe secrets stay server-side.
- Production backend is deployed in live Stripe configuration (`STRIPE_MODE=live`) using the founder-approved existing shared restricted live key, live OJP Work products/prices, dedicated live Customer Portal configuration and dedicated live webhook endpoint, but **live checkout is guarded off (`OJP_BILLING_ALLOW_LIVE=false`)** and no live charge exists. Enabling checkout requires explicit owner approval of the single-subscription live smoke test (see `LIVE_SMOKE_TEST_PLAN.md`) and final public launch approval; legal approval of these policies remains mandatory.
- Updates: OJP Work verifies an Ed25519-signed release manifest and SHA-256 digest; it never installs updates silently. macOS builds are Developer ID signed and Apple notarised/stapled; Windows builds are distributed **unsigned** under explicit founder approval (SmartScreen may warn; never tell users to disable security protections); Linux packages carry detached OpenPGP release signatures. Status is recorded in release `BUILD-INFO` files and must not be overstated.
- Support: email `hello@ojpapps.com` on a reasonable-efforts basis; aim to respond within two business days; Enterprise commitments only as set out in a signed written agreement.

## Publication controls

- Do not remove the “Proposed for review” banners from the website policies or this package until founder and legal review is recorded in [REVIEW_CHECKLIST.md] (in source repository `legal/REVIEW_CHECKLIST.md`).
- Do not publish these drafts in a way that describes them as approved, certified or legal advice.
- Do not enable live checkout, publish the public update feed or make `ojp-work-releases` public until the separate launch approval gates in `STRIPE_PRODUCTION_APPROVAL.md`, `RELEASE_READINESS.md` and `LIVE_SMOKE_TEST_PLAN.md` are satisfied. Founder decisions already recorded: reuse existing shared `OJP Licensing – Production` live Stripe key (shared-credential risk accepted with isolation controls; no new key); unsigned Windows public distribution approved; UK-only GB sales with no VAT added (international tax review not a UK-only launch blocker); Apple notarisation completed using existing authorised App Store Connect credentials.
- Contact for privacy, legal and support matters: **hello@ojpapps.com**.
