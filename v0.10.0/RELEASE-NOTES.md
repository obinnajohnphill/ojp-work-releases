# OJP Work 0.10.0 — Public Release Notes (24 December 2026)

**Status:** Public release for macOS, Windows and Linux by OJP Applications Ltd.
**Source code:** built from code commit `605d48e` on `feature/international-billing` (merged to `main`; proprietary source repository remains private).
**Product page and approved legal policies:** <https://ojpapps.com/ojp-work/>

## Highlights

- **International local-currency subscriptions in 11 supported markets:** United Kingdom (GBP), United States (USD), Canada (CAD), Australia (AUD), New Zealand (NZD), Switzerland (CHF), Japan (JPY), South Africa (ZAR), Singapore (SGD), Norway (NOK) and Hong Kong (HKD). Fixed local prices are stored in Stripe Price `currency_options` on the existing four live prices; **no duplicate products or prices were created** and GBP base prices are unchanged (Professional £19.99/£199.99; Business £39.99/£399.99; Community free).
- **Pricing matches Checkout:** OJP Work shows local plan amounts for the selected billing country/region and the backend passes a validated explicit `currency` to Stripe Checkout. Local `currency_options` override Adaptive Pricing for supported currencies; card issuers may apply conversion/fees if the card currency differs. Unsupported jurisdictions (EU/EEA, India, Nigeria, UAE, Brazil, Mexico and others not in the allowance list) are rejected at checkout and by webhook validation. OJP Applications Ltd is not UK VAT registered; no VAT or sales tax is added while below applicable registration thresholds, and no VAT invoice/tax number is generated. Supported markets were screened against digital-services tax thresholds (see `TAX_CONFIGURATION.md` in the source repository; thresholds must be monitored).
- **Self-service personal data export and secure account deletion:** signed-in users can export account/licensing data as JSON after password confirmation and request account deletion with password + typed `DELETE` followed by a single-use 30-minute email confirmation. Confirmation cancels active paid subscriptions in Stripe before deleting/anonymising account data; deletion aborts if cancellation fails. Local files on the device are never deleted by account deletion.
- **Cross-platform desktop packages refreshed:** macOS arm64 + Universal (Apple Silicon + Intel), Windows x64 NSIS/portable, Linux x86_64/ARM64 AppImage/.deb/.rpm/.tar.gz. Existing agent modes, workflows, documents, research, MCP tools, credential stores and signed user-initiated updates remain.
- **Dependency and security baseline retained:** Pillow, ReportLab and python-pptx remain removed (Python standard-library PDF/PowerPoint writer); runtime vulnerability scans, secret scans and existing hardening retained.

## Included release artefacts (14)

- **macOS arm64 and Universal (`x86_64 + arm64`) DMG + ZIP:** Developer ID signed (hardened runtime + secure timestamp), Apple notarised and stapled, Gatekeeper accepted; native smoke tests passed.
- **Windows x64 NSIS installer + portable ZIP:** built natively on Windows and distributed **unsigned under explicit founder approval** (no Authenticode certificate claimed). Microsoft Defender scan, SHA-256 checksums, native DPAPI/auth/licensing/entitlement/update tests and clean install/launch/DB-bootstrap/uninstall smoke passed. SmartScreen may warn; verify the published SHA-256 checksum, install only from this official repository and never disable Windows security protections.
- **Linux x86_64 and ARM64 AppImage, `.deb`, `.rpm` and `.tar.gz`:** built/tested natively on Ubuntu 24.04, enhanced smoke passed (Secret Service credential round-trip, clean `.deb` install/desktop/launch/uninstall and AppImage Xvfb launch), **OpenPGP signed and verified** with the existing OJP release key (fingerprint `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395`). `SHA256SUMS-linux.txt` + `.asc`, detached `.asc` signatures and public key are included.
- **Metadata:** combined `SHA256SUMS` (14 artefacts), per-platform `BUILD-INFO`, SPDX-2.3 SBOM (`sbom.spdx.json`, 1051 packages), `LINUX-SIGNING.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, platform READMEs, `CHANGELOG.md` and signed 5-platform `update-manifest.json` + `.sig` (Ed25519 `ojp-work-update-1`). Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> and `.sig`.

## Plans and subscriptions

Community is free in every supported market. Local self-serve prices:

| Market (currency) | Professional monthly | Professional annual | Business monthly | Business annual |
| --- | ---: | ---: | ---: | ---: |
| United Kingdom (GBP) | £19.99 | £199.99 | £39.99 | £399.99 |
| United States (USD) | $25.99 | $255.99 | $51.99 | $510.99 |
| Canada (CAD) | CA$36.99 | CA$366.99 | CA$73.99 | CA$733.99 |
| Australia (AUD) | A$39.99 | A$392.99 | A$78.99 | A$784.99 |
| New Zealand (NZD) | NZ$47.99 | NZ$474.99 | NZ$94.99 | NZ$948.99 |
| Switzerland (CHF) | CHF 22.99 | CHF 220.99 | CHF 44.99 | CHF 441.99 |
| Japan (JPY) | ¥4,140 | ¥41,380 | ¥8,280 | ¥82,760 |
| South Africa (ZAR) | R453.99 | R4,534.99 | R906.99 | R9,070.99 |
| Singapore (SGD) | S$33.99 | S$331.99 | S$66.99 | S$663.99 |
| Norway (NOK) | kr 254.99 | kr 2,547.99 | kr 509.99 | kr 5,095.99 |
| Hong Kong (HKD) | HK$200.99 | HK$2,002.99 | HK$400.99 | HK$4,005.99 |

Enterprise is custom by enquiry to <mailto:hello@ojpapps.com>. Paid subscriptions are managed inside OJP Work under Account & billing using Stripe Checkout and the Customer Portal. Prices are charged in the local currency shown for the selected supported market; check the exact amount before confirming payment.

## Live billing and verification

Production licensing at `https://work-licensing.ojpapps.com` runs service version 1.1.0 (`STRIPE_MODE=live`, `OJP_BILLING_ALLOW_LIVE=true`, no deadline; latest deploy `dep-dcmo7hdckfvc73824d90`, 24 December 2026) with the founder-approved existing restricted live Stripe key, live products/prices with 11-currency `currency_options`, dedicated Customer Portal configuration and dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV`. `/health` reports 11 supported markets, 11 billing currencies and `checkout_available=true`.

The Stripe test-mode lifecycle and staging end-to-end checks (SMTP/IMAP verification, USD/CAD/JPY/GBP checkout sessions, rejected excluded/mismatched markets, JSON export, deletion request/confirm/anonymisation, final deletion email) passed. Non-financial live verification created and expired unpaid Checkout Sessions for USD/JPY/CAD/GBP with exact local amounts; **0 live charges, 0 live subscriptions and 0 live invoices exist**. The founder waived the live payment smoke test with residual risk accepted; the first genuine transaction remains monitored via active monitoring/alerting and rollback procedures (`services/licensing/OPERATIONS.md`).

**Open operational blocker:** transactional email still authenticates/display as `ojp.applications@gmail.com` (with `Reply-To: hello@ojpapps.com`) because no `hello@ojpapps.com` Workspace SMTP/OAuth credential was available; no substitute unverified sender was configured. See `KNOWN_LIMITATIONS.md`.

## Legal

Founder-approved policies effective 24 December 2026 (revised for 0.10.0), published at <https://ojpapps.com/ojp-work/terms>, <https://ojpapps.com/ojp-work/eula>, <https://ojpapps.com/ojp-work/privacy> and <https://ojpapps.com/ojp-work/refunds>. Founder approval is **not independent professional legal review or legal advice**; see `LEGAL_REVIEW_STATUS.md` and the source repository's `legal/REVIEW_CHECKLIST.md`.
