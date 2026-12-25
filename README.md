# OJP Work Releases

Distribution repository for **OJP Work 0.11.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 25 December 2026 UTC.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v0.11.0 release assets

All files are under [`v0.11.0/`](v0.11.0/). The verified public release (14 release artefacts) includes:

| Platform | Artifact | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-0.11.0-linux-arm64.AppImage` | 87,370,248 bytes | `2a2bef585ed5e4391c4be3198671e69b5f12b7466cbd0dfbeecd9e12e4cb0b9b` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 arm64 container build; enhanced smoke passed |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-0.11.0-linux-arm64.deb` | 10,902,982 bytes | `89fb26d56ec10ce4c7008a1eeab999a61fd427868b5925267f919cec4cf23dcc` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux ARM64 RPM package | `OJP-Work-0.11.0-linux-arm64.rpm` | 10,908,392 bytes | `7fcd320f307adc921917c972f93ba7a5261ff94a2159a87553d4f19101d28e10` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux ARM64 portable archive | `OJP-Work-0.11.0-linux-arm64.tar.gz` | 10,608,382 bytes | `d42ebbc3c5fdabc08e51e04e0b80a359ae5402fb0a5de94c67b99ae679364c8d` | OpenPGP signed/verified (`.asc`); portable archive |
| Linux x86_64 AppImage | `OJP-Work-0.11.0-linux-x86_64.AppImage` | 89,532,920 bytes | `743a692eea1837d0eb0a668216ebc968f464e6e0c782da32a31d7aadaceb4143` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 x86_64 container build; enhanced smoke passed |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-0.11.0-linux-x86_64.deb` | 11,059,970 bytes | `286d12d855a6e7daf8170bae7f277454588899a09148fb3f6606c4a5116385df` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux x86_64 RPM package | `OJP-Work-0.11.0-linux-x86_64.rpm` | 11,065,035 bytes | `d5c26bfb9d19ddf31a015d87ef67745c9229436aa03befd0c8dad9c037877940` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux x86_64 portable archive | `OJP-Work-0.11.0-linux-x86_64.tar.gz` | 10,811,423 bytes | `f98b33866994078a54bf1f5c7faa6ce261f2833c6fb5155eed48cda152b4d438` | OpenPGP signed/verified (`.asc`); portable archive |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-0.11.0-macos-arm64.dmg` | 13,164,448 bytes | `7ced7c4d6fb54d4b0412b3564f4a46c0b539397a283651e63add2939621ebb60` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Apple Silicon ZIP archive | `OJP-Work-0.11.0-macos-arm64.zip` | 11,547,038 bytes | `5f17ee4645a74c57ba8b852a1d4750dde3967e235b42d442a17cb331ee97a1af` | Same notarised/stapled arm64 app bundle |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-0.11.0-macos-universal.dmg` | 23,666,175 bytes | `eb6e7de6c6300445821837efe6acbca0c837bc9f5ff155617b13614e0e765085` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Universal ZIP archive | `OJP-Work-0.11.0-macos-universal.zip` | 22,097,085 bytes | `0563f54dd0d8eca1a63fad8f9b6a12ffda7f09f1b995918c983544bee03b3b4c` | Same notarised/stapled Universal app bundle |
| Windows x64 portable ZIP | `OJP-Work-0.11.0-windows-x64-portable.zip` | 10,373,364 bytes | `825eaa2f91e3992eab2ae33c391a396ee4f91be41d5708805c1fdf13ecd52407` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; SHA-256, Microsoft Defender scan clean, native Cargo tests 89/89 and native smoke passed; SmartScreen may warn — never disable security protections |
| Windows x64 NSIS installer (current user) | `OJP-Work-0.11.0-windows-x64-setup.exe` | 9,548,448 bytes | `b48f97f71d32740f96648d486304be9fd871a7975cd2770369996b777da0e5dd` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; SHA-256, Microsoft Defender scan clean, native Cargo tests 89/89, clean install/launch/DB-bootstrap/uninstall smoke passed; SmartScreen may warn — never disable security protections |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build); Windows ARM64 is optional future work only and no Windows ARM64 artefact is published or advertised for 0.11.0. No Windows Authenticode signature is claimed or required under the founder-approved unsigned distribution policy. No Windows cross-compilation is used: the Windows package was built natively and verified with SHA-256, Defender scan clean, 89/89 native Cargo tests and install/launch/DB-bootstrap/uninstall smoke.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering both x86_64 and ARM64 (also detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (1,623 bytes, SHA-256 `496a166b261a20f067e5cdd45075a0a3c07455a6de2d33de5e17060ddb5fe827`) and `.sig` (89 bytes, SHA-256 `54a9ef23c1451a079c0b41a02d7f50b5ba0a9746876456913342765546511176`).
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the 0.11.0 source tree (2,545,210 bytes, SHA-256 `e822631831e38d77bc971fc68de95424c16039b3ca64dec5a45c3e12cd678b78`).
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v0.11.0
shasum -a 256 -c SHA256SUMS            # macOS and Windows files
sha256sum -c SHA256SUMS-linux.txt      # Linux
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-0.11.0-linux-x86_64.AppImage.asc OJP-Work-0.11.0-linux-x86_64.AppImage
gpg --verify OJP-Work-0.11.0-linux-arm64.AppImage.asc OJP-Work-0.11.0-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` for the downloaded installer/portable ZIP against `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records the founder-approved unsigned status and do not expect an Authenticode signature. Check the public-key fingerprint matches `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395` before trusting it. The source repository `scripts/verify_release.py` verifies checksum coverage, the signed update manifest and all Linux OpenPGP signatures.

## What is new in 0.11.0

- **International local-currency subscriptions expanded to 27 tax-screened markets:** GB (GBP), US (USD), CA (CAD), AU (AUD), NZ (NZD), CH (CHF), JP (JPY), ZA (ZAR), SG (SGD), NO (NOK), HK (HKD), QA (QAR), BN (BND), TW (TWD), TH (THB), MY (MYR), PH (PHP), AZ (AZN), UA (UAH), EG (EGP), ZM (ZMW), BA (BAM), IS (ISK), BW (BWP), LK (LKR), GI (GIP) and SC (SCR). Fixed local prices are stored in Stripe Price `currency_options` on the existing four live/test prices; no duplicate products/prices were created; GBP base prices are unchanged (Professional £19.99/£199.99; Business £39.99/£399.99; Community free); existing subscriptions were not repriced. The remaining 222 jurisdictions are restricted and rejected at Checkout/webhook validation with documented reasons, thresholds and review dates (`TAX_CONFIGURATION.md` / `tax_jurisdictions.json` in the source repository).
- **Tax-threshold monitoring:** aggregate settled invoice receipts and active-subscription run-rate by billing country/currency; 75% warning, 90% critical and 100% breach alerts, secondary quarterly thresholds, Switzerland worldwide turnover and Singapore global/local tests, unconfigured-jurisdiction revenue, configuration drift and overdue review alerts. OJP Applications Ltd is not currently UK VAT registered; no VAT/sales tax is added while below thresholds and no tax registration/spend was created. Not tax advice.
- **Self-service personal data export and secure account deletion:** password-confirmed JSON export excluding secrets/tokens, and password + typed DELETE with a single-use 30-minute email confirmation. Deletion cancels active paid subscriptions first and aborts if cancellation fails, anonymises/deletes account PII/sessions/tokens/entitlements, retains disclosed pseudonymous billing/audit records, and leaves local device files untouched.
- **Transactional email OAuth2/XOAUTH2 support** plus existing app-password support (partial OAuth fails closed). Actual authenticated/display sender remains `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`; switching to `hello@ojpapps.com` as authenticated sender remains externally blocked on a Workspace credential (no substitute unverified sender used).
- **Cross-platform desktop packages refreshed:** macOS arm64 + Universal (Developer ID signed, Apple notarised/stapled, Gatekeeper accepted, smoke passed); Windows x64 native build (unsigned founder-approved, Defender scan clean, native tests 89/89 incl. DPAPI + sidecar 26/licensing 69, install/launch/DB/uninstall smoke passed); Linux x86_64/ARM64 native Ubuntu 24.04 container builds (OpenPGP signed/verified, enhanced smoke passed). Existing agent modes, workflows, documents, research, MCP tools, credential stores and signed updates remain.
- **Dependency/security baseline retained:** Pillow/ReportLab/python-pptx remain removed (standard-library PDF/PowerPoint writer); secret scans and existing hardening retained.

## Plans and subscriptions

GBP base prices are unchanged: Community £0/£0; Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise custom by written enquiry. Every one of the 27 supported markets has a fixed local-currency price matching Stripe Checkout `currency_options`; exact local prices are published in the product page, approved Subscription Policy and source repository `TAX_CONFIGURATION.md`. Paid subscriptions are managed inside OJP Work under Account & billing using Stripe Checkout and the Customer Portal. Local prices are fixed per market and not converted by Adaptive Pricing for supported currencies; card issuers/Stripe may apply conversion/fees if the card currency differs.

## Live billing and verification

Production licensing at `https://work-licensing.ojpapps.com` runs service version 1.2.0 (`STRIPE_MODE=live`, `OJP_BILLING_ALLOW_LIVE=true`, no deadline; deploy `dep-dcmr0n3bc2fs73eh95j0`, commit `bc98fb0`, live 2026-12-24T23:53:43Z) with the founder-approved existing shared restricted live Stripe key, live products/prices carrying 27-currency `currency_options`, dedicated Customer Portal configuration and dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV`. `/health` reports 27 supported markets, 27 billing currencies, 27 tax-supported markets, `tax_config_reviewed_at=2026-12-24`, `tax_config_next_review=2027-03-31`, `checkout_available=true`, `live_payments_enabled=true`, `email_auth_method=password` and `email_sender_matches_account=false`.

Test-mode lifecycle, staging end-to-end checks and non-financial live verification (USD/JPY/CAD/GBP sessions expiring unpaid) passed. **0 live charges, 0 live subscriptions and 0 live invoices exist**; six expired unpaid live verification sessions exist. The founder permanently waived the live payment smoke test with residual risk accepted; first genuine transaction monitoring and rollback are documented in the source repository.

## Important caveats

- **Authenticated `hello@ojpapps.com` sender (external blocker):** emails currently authenticate/display as `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`; OAuth2 and app-password support are implemented but no Workspace credential for `hello@ojpapps.com` was available. No unverified substitute sender was used.
- **No live payment has been processed:** founder waived the live smoke test; no live charge exists; first genuine transaction is monitored with documented rollback.
- **Current international self-serve scope:** 27 supported markets; 222 restricted jurisdictions with reasons in the source repository's tax matrix. No VAT/sales tax collected while below thresholds.
- **Legal policies are founder-approved, not independently legally reviewed** (effective 24 December 2026, revised for 0.11.0). Independent professional legal review has not been obtained; unresolved items and adviser handover are recorded in the source repository (`legal/REVIEW_CHECKLIST.md`, `legal/LEGAL_ADVISER_HANDOVER.md`).
- **Windows x64 unsigned under founder-approved policy:** SmartScreen may warn; verify published SHA-256 checksums, install only from this official repository and never disable Windows security protections. No Authenticode certificate is claimed. Windows ARM64 is not published.
- **OJP Model v0.3.1 (separate experimental release):** cross-platform CLI runtimes for macOS universal, Linux x86_64 and Windows x86_64; preserved RC3 MLX sidecar remains macOS Apple Silicon only; foundation weights are not bundled. Not a production model/API claim.
- **Visibility and source:** this distribution repository is public; OJP Work's proprietary source repository remains private. Never commit API keys, Stripe secrets, signing keys or customer data here.

## Screenshots

Browser-demo screenshots of OJP Work (labels describe the simulated demo backend). Screenshots are from the labelled browser demo backend: responses, tasks, documents, licences and billing data are simulated locally.

| Workspace and approvals | Account and plans |
| --- | --- |
| ![Workspace showing the activity panel and a pending run_command approval](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/workspace-chat.png) | ![Account and plan view with entitlement and plan cards](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/account.png) |
| **Automations** | **Models** |
| ![Automations view with scheduled workflows and templates](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/automations.png) | ![Models view with provider cards and OJP Model RC3 verification](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/models.png) |
| **Tool permissions** | **Documents** |
| ![Tool permissions matrix with allow, approval and deny decisions](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/permissions.png) | ![Documents view with generated artefacts](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/documents.png) |

### Agent mode menu

![Agent mode menu](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/modes.png)
