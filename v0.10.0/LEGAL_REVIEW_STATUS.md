# OJP Work 0.10.0 — Legal Status and Approved Policies

**Status:** Approved by the founder of OJP Applications Ltd on **24 December 2026** for publication, and revised for OJP Work 0.10.0 on 24 December 2026, subject to the documents accurately reflecting the implemented product and agreed commercial terms.  
**Effective date:** 24 December 2026 (revised for OJP Work 0.10.0)  
**Product:** OJP Work 0.10.0 (macOS, Windows and Linux)  
**Company:** OJP Applications Ltd, company number 12530029, registered office 5 Frederick Beech Grove, Priorslee, Telford, Shropshire, TF2 9YH, England. Contact: **hello@ojpapps.com**.

**Important limitation:** **Independent professional legal review has not been obtained.** Founder approval is not professional legal advice, legal certification or a representation that a solicitor or other qualified lawyer reviewed these documents. Unresolved items are disclosed for legal advisers in the source repository's `legal/REVIEW_CHECKLIST.md`.

## Published policies (effective 24 December 2026; revised for 0.10.0)

- [Terms of Service](https://ojpapps.com/ojp-work/terms)
- [End User Licence Agreement](https://ojpapps.com/ojp-work/eula)
- [Privacy Policy](https://ojpapps.com/ojp-work/privacy)
- [Cancellation, Refund and Support Policy](https://ojpapps.com/ojp-work/refunds)

The maintained source documents and audit hashes are recorded in the OJP Work source repository (`legal/APPROVED_VERSIONS.md`, `legal/CONSOLIDATED_PACKAGE.md`); the proprietary source repository remains private.

## Approved commercial facts

- **Plans (GBP base preserved):** Community £0 (monthly and annual); Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise custom by enquiry.
- **Supported markets and local currency prices:** self-serve subscriptions are available in 11 supported markets — GB (GBP), US (USD), CA (CAD), AU (AUD), NZ (NZD), CH (CHF), JP (JPY), ZA (ZAR), SG (SGD), NO (NOK) and HK (HKD) — with fixed local prices listed in the Terms/Subscription Policy and on the product page. Local-currency prices are stored in Stripe `currency_options` on the existing four prices; no duplicate products were created and existing subscriptions were not repriced. EU/EEA, India, Nigeria, UAE, Brazil, Mexico and other unsupported jurisdictions are excluded at checkout and by webhook validation pending tax/legal registration review.
- **Tax:** OJP Applications Ltd is **not currently UK VAT registered**; no VAT or sales tax is added while below applicable registration thresholds, no VAT/sales tax line or VAT number is generated, Stripe prices use `tax_behavior=unspecified`, and automatic tax and tax-ID collection are disabled. Any future tax registration/change will be disclosed before payment and will not silently increase existing subscriptions.
- **Billing:** subscriptions are purchased and managed inside OJP Work under **Account & billing** through Stripe Checkout and the Customer Portal; visiting the website or downloading the app does not start a payment or subscription. The selected local-currency amount at Checkout is the amount charged for the selected monthly or annual period.
- **Data controls:** signed-in users can export account/licensing data as JSON after password confirmation and request self-service account deletion (password + typed DELETE + single-use 30-minute email confirmation). Deletion cancels active paid subscriptions before anonymising/deleting account data (and aborts if cancellation fails); pseudonymous billing/audit records and encrypted backups follow the retention schedule; local files on the device are not deleted. Manual support remains at `hello@ojpapps.com`.
- **Live billing:** enabled for the 11 supported markets following passing Stripe test-mode lifecycle checks, staging end-to-end verification and non-financial live verification of credentials, products/prices with 11-currency `currency_options`, portal configuration and the dedicated live webhook. The live payment smoke test was waived by the founder on 24 December 2026 with residual risk accepted; **no live charge, subscription or invoice exists**.
- **Transactional email:** sent through the existing OJP Applications Google email account (`ojp.applications@gmail.com` displayed as authenticated sender) with `Reply-To: hello@ojpapps.com`. Switching the authenticated sender to `hello@ojpapps.com` remains blocked by the absence of Workspace SMTP/OAuth credentials for that address; no substitute sender was used. SPF/DKIM are present; DMARC is `p=none`.
- **Licensing:** production licensing service at `https://work-licensing.ojpapps.com` (v1.1.0, latest deploy `dep-dcmo7hdckfvc73824d90`); `ojp-work-prod-1` Ed25519 entitlement key embedded in desktop builds; 14-day offline grace after expiry of the last successful online refresh; revocation takes effect on refresh or when offline grace ends.

## Platform signing and updates

- **macOS:** Developer ID signed (hardened runtime and secure timestamp), Apple notarised and stapled, Gatekeeper accepted (arm64 and Universal).
- **Windows x64:** distributed **unsigned** under explicit founder-approved public distribution policy; no Authenticode certificate is claimed. SmartScreen may warn; never disable Windows security protections; verify published SHA-256 checksums.
- **Linux x86_64/ARM64:** AppImage, `.deb`, `.rpm` and `.tar.gz` OpenPGP-signed with the OJP release key (fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`); verify signed `SHA256SUMS-linux.txt`, detached `.asc` files and published checksums.
- **Updates:** user-initiated; the app verifies an Ed25519-signed update manifest and SHA-256 digest before saving a package, and never installs updates silently. Public signed feed: <https://ojpapps.com/ojp-work/updates/stable.json> + `.sig`.

## Unresolved items for legal advisers

Independent professional legal review of the Terms, EULA, Privacy Notice, Acceptable Use/AI Disclosure and Subscription/Refund/Support Policy; consumer cancellation/consent wording at Checkout (no reliance on a 14-day immediate-supply waiver without compliant acknowledgement); unfair-terms/auto-renewal review; UK GDPR retention/DPO/ICO and international transfer documentation; age threshold; ongoing digital-services tax threshold/registration monitoring in the 11 supported markets and excluded jurisdictions; Workspace `hello@ojpapps.com` sender credential and DMARC enforcement; backup/alert access governance. These are recorded in the source repository's `legal/REVIEW_CHECKLIST.md`.
