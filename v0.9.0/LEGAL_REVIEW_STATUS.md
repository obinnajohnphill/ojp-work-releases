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
| [EULA.md](EULA.md) | Licence grant, restrictions, activation/offline verification/revocation, updates, acceptable use, IP, third-party components, AI outputs, liability, governing law |
| [TERMS_OF_SERVICE.md](TERMS_OF_SERVICE.md) | Account, plans and approved pricing, Stripe billing, cancellation/refunds, support, updates, third-party services, liability, termination, consumer rights |
| [PRIVACY_NOTICE.md](PRIVACY_NOTICE.md) | Local-first storage and platform paths, OS credential storage, network transmissions, account/licensing data, Stripe, Google Workspace email, retention, rights, international transfers, cookies |
| [ACCEPTABLE_USE_AND_AI_DISCLOSURE.md](ACCEPTABLE_USE_AND_AI_DISCLOSURE.md) | Acceptable use, AI content limitations, local vs cloud data, third-party model/provider disclosure, OJP Model experimental status, human review and backups |
| [SUBSCRIPTION_AND_SUPPORT_POLICY.md](SUBSCRIPTION_AND_SUPPORT_POLICY.md) | Approved pricing, billing intervals, tax status, cancellation steps, statutory rights, refunds, support, licence activation/expiry/revocation/offline grace |
| [REVIEW_CHECKLIST.md](REVIEW_CHECKLIST.md) | Founder/legal approval gates, open items and publication controls |
| [CONSOLIDATED_PACKAGE.md](CONSOLIDATED_PACKAGE.md) | Single-file consolidated copy of the full draft package for founder/legal review (not approved) |

## Reconciliation with existing OJP IDE and OJP AI Platform policies

The OJP Work drafts were compared against the current OJP IDE and OJP AI Platform policies on the website source repository (checked 24 December 2026):

- **OJP IDE:** its EULA and Privacy Policy are themselves marked **draft for professional legal review** (3 December 2026), not final approved documents. They cover a free/proprietary local-first coding desktop with no paid subscriptions, accounts, licensing server, transactional email or refund policy. This package reuses the proprietary-licence structure, ownership/restrictions, local-first and credential-store wording, third-party provider disclosure, no-telemetry statement, no-backup warning, and England & Wales law/liability approach where suitable. OJP Work adds accounts, Stripe subscriptions/portal, transactional email, Ed25519 entitlements with offline grace/revocation, multi-platform update signing/notarisation status, generated-document handling and UK consumer/refund terms that have no counterpart in OJP IDE.
- **OJP AI Platform:** its EULA, Terms and Privacy pages describe the free 0.9.1 self-hosted/customer-controlled evaluation release with strict-local inference, no central accounts, no paid subscriptions/Stripe and no customer-data processing by OJP. This package adapts the customer-data ownership and security-responsibility concepts, AI-output/professional-judgement limits, third-party model notices, no-certification/no-SLA caveats and cautious support-diagnostics wording. OJP AI Platform's statements that no paid subscriptions exist, that OJP does not receive data and that customers operate/back up the deployment **do not apply** to OJP Work's independent account/licensing service, paid Stripe billing, transactional email and encrypted off-host backups.
- **Corporate website policies:** the OJP Applications website Terms/Privacy/Cookie Policy remain separate; legal review should confirm precedence and cross-links with these product-specific drafts.

Neither existing product policy is treated as approved or automatically applicable to OJP Work. The differences above are material and require founder/legal sign-off.

## Approved commercial facts referenced (do not drift without owner approval)

- Plans: Community **£0**; Professional **£19.99/month or £199.99/year**; Business **£39.99/month or £399.99/year**; Enterprise **custom by enquiry** (GBP).
- OJP Applications Ltd is **not currently UK VAT registered**; approved configuration displays no VAT added, no VAT lines/VAT number, Stripe `tax_behavior=unspecified`, automatic tax and tax-ID collection disabled. Sales are currently restricted to **GB** pending international digital-services tax review.
- Paid features: Professional and Business are self-serve through the OJP Work app using Stripe Checkout/Customer Portal; no payment is taken by merely downloading the app or visiting the website.
- Production licensing service: `https://work-licensing.ojpapps.com`; staging: `https://work-licensing-staging.ojpapps.com`. The desktop app embeds the production Ed25519 public key; private signing keys and Stripe secrets stay server-side.
- Production backend is deployed in live Stripe configuration (`STRIPE_MODE=live`) using the founder-approved existing shared restricted live key, live OJP Work products/prices, dedicated live Customer Portal configuration and dedicated live webhook endpoint, but **live checkout is guarded off (`OJP_BILLING_ALLOW_LIVE=false`)** and no live charge exists. Enabling checkout requires explicit owner approval of the single-subscription live smoke test (see `LIVE_SMOKE_TEST_PLAN.md`) and final public launch approval; legal approval of these policies remains mandatory.
- Updates: OJP Work verifies an Ed25519-signed release manifest and SHA-256 digest; it never installs updates silently. macOS builds are Developer ID signed and Apple notarised/stapled; Windows builds are distributed **unsigned** under explicit founder approval (SmartScreen may warn; never tell users to disable security protections); Linux packages carry detached OpenPGP release signatures. Status is recorded in release `BUILD-INFO` files and must not be overstated.
- Support: email `hello@ojpapps.com` on a reasonable-efforts basis; aim to respond within two business days; Enterprise commitments only as set out in a signed written agreement.
- Transactional email is sent by OJP Applications Ltd through the existing OJP Applications Google email account (authenticated as `ojp.applications@gmail.com`; messages may display that sender address) with `Reply-To: hello@ojpapps.com`. Support, legal and privacy contact remains `hello@ojpapps.com`.
- Operations: production licensing runs inside the existing OJP Licensing Render service with data on its persistent `/data` disk; Render owner failure notifications are enabled to the workspace admin email; runtime monitoring/alerting scans health, configuration invariants, databases, disk/memory, TLS expiry and worker logs and alerts the authorised administrator; daily encrypted off-host backups are emailed to the corporate mailbox with the key held separately. See `services/licensing/OPERATIONS.md`.

## Unresolved legal concerns for founder/legal adviser

These are drafting questions, not legal advice; all remain open until signed off:

1. **Professional review:** none of these documents has been reviewed by a solicitor or other qualified lawyer.
2. **Consumer cancellation waiver:** Checkout currently supplies paid access immediately but does not present an explicit tick-box/acknowledgement of loss of the 14-day cancellation right. Legal review must confirm compliant pre-contract information and consent wording before relying on any waiver; otherwise the statutory cancellation/refund right should be honoured.
3. **Fairness/unfair terms:** liability caps, restrictions on reverse engineering/competing use, suspension/termination and auto-renewal notices need review under the Consumer Rights Act 2015 unfair-terms rules and applicable UK subscription/consumer protection reforms (including DMCCA measures).
4. **UK GDPR:** retention periods (including 6-year account/billing and 30-day backups), controller/processor roles, transfer mechanism for Stripe/Google/Render/Vercel, DPO necessity and ICO registration/fee status need confirmation. Off-host backup copies in the Workspace mailbox must be managed under the stated 30-day retention.
5. **Age threshold:** the drafts say not directed at under-13s; legal review should confirm the appropriate child/age threshold and safeguards for the UK/EU market.
6. **Tax and geography:** UK VAT non-registration, no-VAT display and GB-only sales are operational facts; international digital-services tax analysis is required before enabling non-GB sales and checkout/tax wording should be reviewed.
7. **Email sender identity:** actual transactional messages authenticate as `ojp.applications@gmail.com` (Gmail rewrites the `From` header) with `Reply-To: hello@ojpapps.com`. Before relying on “sent from hello@ojpapps.com” wording, either configure a verified send-as/Workspace alias or retain the accurate sender/reply-to description. SPF/DKIM/DMARC alignment is `p=none` at present.
8. **Account deletion/export:** there is no self-serve erasure or data export UI in 0.9.0; deletion is by email request and must be operated consistently with the retention schedule and encrypted backups.
9. **OJP IDE policies:** the existing OJP IDE EULA/Privacy pages are themselves drafts for legal review; they cannot be relied on as an approved precedent.
10. **Monitoring/backup access:** alert and backup recipients, mailbox access controls, key custody and retention pruning should be confirmed by the business owner and legal adviser.

## Publication controls

- Do not remove the “Proposed for review” banners from the website policies or this package until founder and legal review is recorded in [REVIEW_CHECKLIST.md](REVIEW_CHECKLIST.md).
- Do not publish these drafts in a way that describes them as approved, certified or legal advice.
- Do not enable live checkout, publish the public update feed or make `ojp-work-releases` public until the separate launch approval gates in `STRIPE_PRODUCTION_APPROVAL.md`, `RELEASE_READINESS.md` and `LIVE_SMOKE_TEST_PLAN.md` are satisfied. Founder decisions already recorded: reuse existing shared `OJP Licensing – Production` live Stripe key (shared-credential risk accepted with isolation controls; no new key); unsigned Windows public distribution approved; UK-only GB sales with no VAT added (international tax review not a UK-only launch blocker); Apple notarisation completed using existing authorised App Store Connect credentials.
- Contact for privacy, legal and support matters: **hello@ojpapps.com**.
