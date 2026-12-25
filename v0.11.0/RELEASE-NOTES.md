# OJP Work 0.11.0 — Public Release Notes (25 December 2026 UTC)

**Status:** Public release for macOS, Windows x64 and Linux by OJP Applications Ltd.
**Source code:** built from source commit `8137ac7e0a796d21e8252c4f9a51bbb34268556a` (private source repository remains private; binaries for macOS/Linux were rebuilt locally and Windows natively from the same source commit).
**Product page and approved legal policies:** <https://ojpapps.com/ojp-work/>

## Highlights

- **Expanded tax-screened availability to 27 markets:** United Kingdom (GBP), United States (USD), Canada (CAD), Australia (AUD), New Zealand (NZD), Switzerland (CHF), Japan (JPY), South Africa (ZAR), Singapore (SGD), Norway (NOK), Hong Kong (HKD), Qatar (QAR), Brunei Darussalam (BND), Taiwan (TWD), Thailand (THB), Malaysia (MYR), Philippines (PHP), Azerbaijan (AZN), Ukraine (UAH), Egypt (EGP), Zambia (ZMW), Bosnia and Herzegovina (BAM), Iceland (ISK), Botswana (BWP), Sri Lanka (LKR), Gibraltar (GIP) and Seychelles (SCR). Fixed local prices are stored in Stripe Price `currency_options` on the existing four live/test prices; **no duplicate products or prices were created** and GBP base prices are unchanged (Professional £19.99/£199.99; Business £39.99/£399.99; Community free). Existing subscriptions were not repriced.
- **Jurisdiction tax-threshold monitoring:** `services/licensing/tax_jurisdictions.json` records 27 enabled markets plus 222 restricted jurisdictions with thresholds, B2B/B2C position, location evidence, authoritative sources and review date `2027-03-31`. `tax_monitor.py` aggregates settled invoice receipts and active-subscription run-rate by billing country/currency and alerts at 75%/90%/100%, secondary quarterly thresholds, Switzerland worldwide turnover and Singapore global/local tests, unconfigured-jurisdiction revenue, configuration drift and overdue reviews. OJP Applications Ltd is **not currently UK VAT registered**; no VAT/sales tax is added while below thresholds, `tax_behavior=unspecified`, automatic tax/tax-ID collection off, and no registration/tax spend was created. This is an engineering/commercial screen, not tax advice.
- **Stripe Checkout and webhook validation:** 27 supported markets/currencies are validated at Checkout (unsupported 403; mismatched currency 400) and again by signed webhook validation using actual billing country; checkout is unavailable for the remaining 222 restricted jurisdictions.
- **Self-service personal data export and secure account deletion:** password-confirmed JSON account/licensing export (excluding secrets/tokens) and password + typed DELETE deletion with a single-use 30-minute email confirmation. Deletion cancels active paid subscriptions first and aborts if cancellation fails, then anonymises/deletes account PII/sessions/tokens/entitlements while retaining disclosed pseudonymous billing/audit records. Local files on the device are not deleted.
- **Transactional email OAuth2 support:** Google OAuth2 SMTP (XOAUTH2) support plus existing app-password transport, with fail-closed partial OAuth configuration. The actual authenticated/display sender remains `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`; switching to `hello@ojpapps.com` as authenticated sender is externally blocked on a missing Workspace credential (no substitute sender used).
- **Cross-platform packages refreshed for 0.11.0:** macOS arm64 and Universal (Apple Silicon + Intel) Developer ID signed, Apple notarised/stapled and Gatekeeper accepted; Windows x64 built natively, SHA-256 verified, Microsoft Defender scan clean, native tests 89/89 and install/launch/SQLite DB/uninstall smoke passed, distributed **unsigned under founder-approved policy**; Linux x86_64/ARM64 built in native Ubuntu 24.04 containers, OpenPGP signed/verified with existing OJP release key, enhanced smoke passed.
- **Local/native/Docker build fallback documented:** `scripts/build_local_release.sh` and `scripts/linux_builder.Dockerfile`; GitHub Actions was waived as a release requirement after an account billing block (no paid runners/minutes/spend), active workflows are disabled and the temporary Windows CI transport repo was cleaned (workflows removed, secret deleted, private).

## Included release artefacts (14)

- **macOS arm64 and Universal (`x86_64 + arm64`) DMG + ZIP:** Developer ID signed (hardened runtime + secure timestamp), Apple notarised and stapled, Gatekeeper accepted; native smoke tests passed.
- **Windows x64 NSIS installer + portable ZIP:** native Windows build; distributed **unsigned under explicit founder approval** (no Authenticode certificate claimed). Microsoft Defender scan clean (no threats), SHA-256 checksums, native Cargo tests 89/89 including DPAPI/auth/licensing/entitlement/update, sidecar 26/licensing 69 tests and clean install/launch/SQLite DB bootstrap/uninstall smoke passed. SmartScreen may warn; verify the published SHA-256 checksum, install only from this official repository and never disable Windows security protections.
- **Linux x86_64 and ARM64 AppImage, `.deb`, `.rpm` and `.tar.gz`:** built in native Ubuntu 24.04 containers, enhanced smoke passed (Secret Service credential round-trip, clean `.deb` install/desktop icon/launch/DB creation/uninstall and AppImage Xvfb launch), **OpenPGP signed and verified** with the existing OJP release key (fingerprint `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395`). `SHA256SUMS-linux.txt` + `.asc`, detached `.asc` signatures and public key are included.
- **Metadata:** combined `SHA256SUMS` (14 artefacts), per-platform `BUILD-INFO`, SPDX-2.3 SBOM, `LINUX-SIGNING.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, platform READMEs, `CHANGELOG.md`, `LEGAL_REVIEW_STATUS.md` and signed 5-platform `update-manifest.json` + `.sig` (Ed25519 `ojp-work-update-1`). Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> and `.sig`.

## Plans and subscriptions

Community is free in every supported market. Local self-serve prices (GBP base preserved):

| Market (currency) | Professional monthly | Professional annual | Business monthly | Business annual |
| --- | ---: | ---: | ---: | ---: |
| United Kingdom (GB) | GBP | £19.99 | £199.99 | £39.99 | £399.99 |
| United States (US) | USD | $25.99 | $255.99 | $51.99 | $510.99 |
| Canada (CA) | CAD | CA$36.99 | CA$366.99 | CA$73.99 | CA$733.99 |
| Australia (AU) | AUD | A$39.99 | A$392.99 | A$78.99 | A$784.99 |
| New Zealand (NZ) | NZD | NZ$47.99 | NZ$474.99 | NZ$94.99 | NZ$948.99 |
| Switzerland (CH) | CHF | CHF 22.99 | CHF 220.99 | CHF 44.99 | CHF 441.99 |
| Japan (JP) | JPY | ¥4,140 | ¥41,380 | ¥8,280 | ¥82,760 |
| South Africa (ZA) | ZAR | R453.99 | R4,534.99 | R906.99 | R9,070.99 |
| Singapore (SG) | SGD | S$33.99 | S$331.99 | S$66.99 | S$663.99 |
| Norway (NO) | NOK | kr 254.99 | kr 2,547.99 | kr 509.99 | kr 5,095.99 |
| Hong Kong (HK) | HKD | HK$200.99 | HK$2,002.99 | HK$400.99 | HK$4,005.99 |
| Qatar (QA) | QAR | QAR 92.99 | QAR 928.99 | QAR 185.99 | QAR 1,856.99 |
| Brunei Darussalam (BN) | BND | BND 33.99 | BND 331.99 | BND 66.99 | BND 663.99 |
| Taiwan (TW) | TWD | NT$843.99 | NT$8,437.99 | NT$1,687.99 | NT$16,874.99 |
| Thailand (TH) | THB | ฿868.99 | ฿8,688.99 | ฿1,737.99 | ฿17,376.99 |
| Malaysia (MY) | MYR | RM106.99 | RM1,063.99 | RM212.99 | RM2,127.99 |
| Philippines (PH) | PHP | ₱1,637.99 | ₱16,383.99 | ₱3,276.99 | ₱32,768.99 |
| Azerbaijan (AZ) | AZN | ₼43.99 | ₼434.99 | ₼86.99 | ₼868.99 |
| Ukraine (UA) | UAH | ₴1,150.99 | ₴11,511.99 | ₴2,301.99 | ₴23,024.99 |
| Egypt (EG) | EGP | E£1,374.99 | E£13,754.99 | E£2,750.99 | E£27,509.99 |
| Zambia (ZM) | ZMW | K573.99 | K5,741.99 | K1,148.99 | K11,483.99 |
| Bosnia and Herzegovina (BA) | BAM | KM46.99 | KM467.99 | KM93.99 | KM934.99 |
| Iceland (IS) | ISK | kr 3,250 | kr 32,450 | kr 6,490 | kr 64,900 |
| Botswana (BW) | BWP | P380.99 | P3,807.99 | P761.99 | P7,616.99 |
| Sri Lanka (LK) | LKR | Rs 8,503.99 | Rs 85,071.99 | Rs 17,010.99 | Rs 170,146.99 |
| Gibraltar (GI) | GIP | GIP 19.99 | GIP 199.99 | GIP 39.99 | GIP 399.99 |
| Seychelles (SC) | SCR | SR 375.99 | SR 3,753.99 | SR 750.99 | SR 7,506.99 |

Enterprise is custom by written enquiry to <mailto:hello@ojpapps.com>. Paid subscriptions are managed inside OJP Work under Account & billing using Stripe Checkout and the Customer Portal. Prices are charged in the local currency shown for the selected supported market; check the exact amount before confirming payment. Local prices are fixed and not converted by Adaptive Pricing for supported currencies; card issuers/Stripe may apply conversion/fees if the card currency differs.

## Live billing and verification

Production licensing at `https://work-licensing.ojpapps.com` runs service version 1.2.0 (`STRIPE_MODE=live`, `OJP_BILLING_ALLOW_LIVE=true`, no deadline; deploy `dep-dcmr0n3bc2fs73eh95j0`, commit `bc98fb0`, live 2026-12-24T23:53:43Z) using the founder-approved existing shared restricted live Stripe key, live products/prices with 27-currency `currency_options`, dedicated Customer Portal configuration and dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV`. `/health` reports 27 supported markets, 27 billing currencies, 27 tax-supported markets, `tax_config_reviewed_at=2026-12-24`, `tax_config_next_review=2027-03-31`, `checkout_available=true`, `live_payments_enabled=true`, `email_auth_method=password` and `email_sender_matches_account=false`.

Test-mode lifecycle, staging end-to-end checks (SMTP/IMAP verification, Checkout, rejected excluded/mismatched markets, export and deletion) and non-financial live verification (USD/JPY/CAD/GBP sessions, expired unpaid) passed. **0 live charges, 0 live subscriptions and 0 live invoices exist** (six expired unpaid live verification sessions). The founder permanently waived the live payment smoke test with residual risk accepted; the first genuine transaction remains monitored via active monitoring/alerting and rollback procedures (`services/licensing/OPERATIONS.md`).

**Open external dependency:** transactional email still authenticates/displays as `ojp.applications@gmail.com` (with `Reply-To: hello@ojpapps.com`) because no `hello@ojpapps.com` Workspace credential was available; OAuth2 and app-password support are implemented. See `KNOWN_LIMITATIONS.md` and `services/licensing/EMAIL_SENDER.md`.

## Legal

Founder-approved policies effective 24 December 2026 (revised for OJP Work 0.11.0), published at <https://ojpapps.com/ojp-work/terms>, <https://ojpapps.com/ojp-work/eula>, <https://ojpapps.com/ojp-work/privacy> and <https://ojpapps.com/ojp-work/refunds>. Founder approval is **not independent professional legal review or legal advice**; see `LEGAL_REVIEW_STATUS.md` and the source repository's `legal/REVIEW_CHECKLIST.md`/`LEGAL_ADVISER_HANDOVER.md`.
