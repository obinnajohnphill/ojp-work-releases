# OJP Work 0.9.0 — Legal Status and Approved Policies

**Status:** Approved by the founder of OJP Applications Ltd on **24 December 2026** for publication, subject to the documents accurately reflecting the implemented product and agreed commercial terms.  
**Effective date:** 24 December 2026  
**Product:** OJP Work 0.9.0 (macOS, Windows and Linux)  
**Company:** OJP Applications Ltd, company number 12530029, registered office 5 Frederick Beech Grove, Priorslee, Telford, Shropshire, TF2 9YH, England. Contact: **hello@ojpapps.com**.

**Important limitation:** **Independent professional legal review has not been obtained.** Founder approval is not professional legal advice, legal certification or a representation that a solicitor or other qualified lawyer reviewed these documents. Unresolved items are disclosed for legal advisers below.

## Published policies (effective 24 December 2026)

- [Terms of Service](https://ojpapps.com/ojp-work/terms)
- [End User Licence Agreement](https://ojpapps.com/ojp-work/eula)
- [Privacy Policy](https://ojpapps.com/ojp-work/privacy)
- [Cancellation, Refund and Support Policy](https://ojpapps.com/ojp-work/refunds)

The maintained source documents and audit hashes are recorded in the OJP Work source repository (`legal/APPROVED_VERSIONS.md` and `legal/CONSOLIDATED_PACKAGE.md`); the proprietary source repository remains private.

## Approved commercial facts

- **Plans:** Community **£0** (monthly and annual); Professional **£19.99/month or £199.99/year**; Business **£39.99/month or £399.99/year**; Enterprise **custom by enquiry** (GBP).
- **Tax and geography:** OJP Applications Ltd is **not currently UK VAT registered**; prices are displayed and charged with no VAT added, no VAT line or VAT number; live Stripe prices use `tax_behavior=unspecified`; automatic tax and tax-ID collection are disabled. Paid sales are currently restricted to **GB (United Kingdom)** pending international digital-services tax review.
- **Billing:** subscriptions are purchased and managed inside OJP Work under **Account & billing** through Stripe Checkout and the Stripe Customer Portal; visiting the website or downloading the app does not itself start a payment or subscription.
- **Live billing:** enabled for eligible UK customers following passing Stripe test-mode lifecycle checks and non-financial live verification of credentials, products/prices, portal configuration and the dedicated live webhook. A live payment smoke test was waived by the founder on 24 December 2026 with residual risk accepted; **no live charge was made before public launch**.
- **Licensing:** production licensing service at `https://work-licensing.ojpapps.com`; `ojp-work-prod-1` Ed25519 entitlement key embedded in desktop builds; 14-day offline grace after expiry of the last successful online refresh; revocation takes effect on refresh or when offline grace ends.

## Platform signing and updates

- **macOS:** Developer ID signed (hardened runtime and secure timestamp), Apple notarised and stapled, Gatekeeper accepted.
- **Windows x64:** distributed **unsigned** under explicit founder-approved public distribution policy; no Authenticode certificate is claimed. SmartScreen may warn; never disable Windows security protections; verify published SHA-256 checksums.
- **Linux:** AppImage, `.deb`, `.rpm` and `.tar.gz` carry detached OpenPGP signatures with the OJP release key (fingerprint `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395`).
- **Updates:** user-initiated only; Ed25519-signed manifest (`ojp-work-update-1`) and SHA-256 digest verification; no silent installation or background polling. Public signed feed: `https://ojpapps.com/ojp-work/updates/stable.json` and `.sig`.

## Unresolved points disclosed to legal advisers

The founder approved publication with these items recorded for professional legal follow-up:

1. No independent solicitor/legal review has been obtained.
2. Checkout supplies paid access immediately but does not present a separate tick-box waiving the 14-day cancellation right; OJP will not rely on any waiver unless clearly presented and accepted at Checkout and will honour mandatory consumer rights.
3. Fairness of liability limits, restrictions, suspension/termination and auto-renewal notices under the Consumer Rights Act 2015 and applicable UK consumer/subscription reforms requires legal review.
4. UK GDPR confirmation of retention periods (6-year account/billing records; 30-day encrypted backups; logs/support retention), controller/processor roles, international transfer mechanisms for Stripe/Google/Render/Vercel, DPO necessity and ICO registration/fee status.
5. Age threshold and child-safeguard wording require legal confirmation.
6. International digital-services tax analysis is required before enabling non-GB sales.
7. Transactional email authenticates as `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`; a verified `hello@ojpapps.com` send-as alias and DMARC enforcement are future improvements.
8. Account deletion/export is email-only in 0.9.0; procedures must remain consistent with retention and encrypted backups.
9. Existing OJP IDE policy pages are themselves drafts for legal review and are not relied on as an approved precedent.
10. Alert/backup recipients, mailbox access controls, key custody and retention pruning should be confirmed at business-owner level.

Contact for privacy, legal and support matters: **hello@ojpapps.com**.
