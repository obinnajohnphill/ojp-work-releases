# OJP Work Releases

Distribution repository for **OJP Work 0.10.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 24 December 2026.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v0.10.0 release assets

All files are under [`v0.10.0/`](v0.10.0/). The verified public release (14 release artefacts) includes:

| Artifact | File | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-0.10.0-linux-arm64.AppImage` | 87,370,248 bytes | `7c8afeb5c0638d9c6f885154402120008719f1dc27da15cb7a235c4504a41d49` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-0.10.0-linux-arm64.deb` | 10,899,954 bytes | `2c48ca38e55c35be3cb99c94049ac7deade3d6c5c2d3b93f26175b360ef6e682` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux ARM64 RPM package | `OJP-Work-0.10.0-linux-arm64.rpm` | 10,905,366 bytes | `4ad95560ff7a01e389c156405ca681a2130401b4b513808ce48738260dcc07bf` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux ARM64 portable archive | `OJP-Work-0.10.0-linux-arm64.tar.gz` | 10,605,544 bytes | `a903f41fb4d84461982bc1ee4615e71dbe17c2007f86e0fcc8068ad3b70e2d02` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 AppImage | `OJP-Work-0.10.0-linux-x86_64.AppImage` | 89,532,920 bytes | `f7c771ff09607002511a6f684cae8d476edf99ede77f97ff56d5f3e2e6f43252` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-0.10.0-linux-x86_64.deb` | 11,056,344 bytes | `a6814ee159666f7a9dc247f44c86bd35892bf83d2e8ab733acb583c65eb3994c` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 RPM package | `OJP-Work-0.10.0-linux-x86_64.rpm` | 11,061,548 bytes | `53baf30c15b8e3bf510ad9006a1f5c7e44bd3858a5a695e43aa6b2baf143bdd3` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 portable archive | `OJP-Work-0.10.0-linux-x86_64.tar.gz` | 10,808,789 bytes | `6a698d92d5df20f9a96472728757e6d83fe1fceaa9f270d68a4bf06fe8dd4f69` | OpenPGP signed/verified with OJP release key (`.asc`) |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-0.10.0-macos-arm64.dmg` | 13,147,167 bytes | `8d1e3bec63ef24e9dc1d02329882fd1eae8e1535332012ee667f39f8aec0218f` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| macOS Apple Silicon ZIP application archive | `OJP-Work-0.10.0-macos-arm64.zip` | 11,566,795 bytes | `c2895c484e8c8fb6d6b3b31c3274de74f2c562644ffd2dec20ff6742ba1cd601` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-0.10.0-macos-universal.dmg` | 23,661,080 bytes | `6f4b21a7a497dfe1e25952b427d0a056157c90529115ada7f9c4d94b24836595` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| macOS Universal ZIP application archive | `OJP-Work-0.10.0-macos-universal.zip` | 22,092,023 bytes | `b2b41ba4a4fae48c3dad68c12c16f4e88fc309c5666927ad0112d22d2210ec4b` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| Windows x64 portable ZIP | `OJP-Work-0.10.0-windows-x64-portable.zip` | 10,369,970 bytes | `f52e499db93442815aaff5ed7a068d383d117bc8ef14bbbb39534672ae7e93b8` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; SHA-256, Microsoft Defender scan and native smoke verified; SmartScreen may warn — never disable security protections |
| Windows x64 NSIS installer (current user) | `OJP-Work-0.10.0-windows-x64-setup.exe` | 9,545,722 bytes | `2922fea4d58469c13338dfcac63f077388f12dca8d51571e1ad102442cdee75d` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; SHA-256, Microsoft Defender scan and native smoke verified; SmartScreen may warn — never disable security protections |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build; `lipo` confirms `x86_64 arm64`); Windows ARM64 is a future enhancement only and no Windows ARM64 artefact is published or advertised for 0.10.0. No Windows Authenticode signature is claimed or required under the founder-approved unsigned distribution policy.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering both x86_64 and ARM64 (also detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. The public signed update feed is activated at <https://ojpapps.com/ojp-work/updates/stable.json> with signature <https://ojpapps.com/ojp-work/updates/stable.json.sig>.
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the rebuilt source release (1,051 packages).
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v0.10.0
shasum -a 256 -c SHA256SUMS            # macOS and Windows files
sha256sum -c SHA256SUMS-linux.txt      # Linux
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-0.10.0-linux-x86_64.AppImage.asc OJP-Work-0.10.0-linux-x86_64.AppImage
gpg --verify OJP-Work-0.10.0-linux-arm64.AppImage.asc OJP-Work-0.10.0-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` for the downloaded installer/portable ZIP against `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records the founder-approved unsigned status and do not expect an Authenticode signature. Check the public-key fingerprint matches `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395` before trusting it. The source repository `scripts/verify_release.py` verifies checksum coverage, the signed update manifest and all Linux OpenPGP signatures.

## What is new in 0.10.0

- **International local-currency subscriptions in 11 supported markets:** GB (GBP), US (USD), CA (CAD), AU (AUD), NZ (NZD), CH (CHF), JP (JPY), ZA (ZAR), SG (SGD), NO (NOK) and HK (HKD) with fixed local prices on the existing four live Stripe prices via `currency_options`; no duplicate products/prices, GBP base prices unchanged (Professional £19.99/£199.99; Business £39.99/£399.99; Community free). Excluded jurisdictions (EU/EEA, India, Nigeria, UAE, Brazil, Mexico and others outside the supported list) are rejected at checkout and by webhook validation. No VAT/sales tax is added while below applicable registration thresholds; thresholds must be monitored and terms/tax wording reviewed.
- **Self-service JSON print/export and secure account deletion:** signed-in users can export account/licensing data with password confirmation and request account deletion (password + typed DELETE + single-use 30-minute email confirmation). Deletion cancels active paid subscriptions first and aborts if cancellation fails, then anonymises/deletes account data while retaining pseudonymous billing/audit records and encrypted backups as disclosed.
- **Desktop/UI and backend:** Account and plan view shows supported billing countries/regions with local prices and currency badge plus export/deletion controls; zero-decimal JPY invoice display fixed; backend version 1.1.0 enforces country/currency validation, explicit Checkout currency, audit events and deleted-account guards.
- **Packages refreshed for macOS (arm64 + Universal), Windows x64 (unsigned, founder-approved) and Linux x86_64/ARM64**, with new checksums and signed update manifest. Native Windows x64 build, Defender scan, DPAPI/native tests and install/launch/uninstall smoke passed; Linux packages OpenPGP-signed/verified with enhanced smoke passed; macOS arm64/Universal Developer ID signed, Apple notarised/stapled and Gatekeeper accepted.

## Important caveats

- **macOS:** both Universal and arm64 apps/DMGs are Developer ID signed (hardened runtime + timestamp), Apple notarised, stapled and Gatekeeper accepted (`spctl` = `accepted`, `source=Notarized Developer ID`); native smoke tests passed.
- **Windows:** builds are unsigned under explicit founder approval; native Windows x64 build, Microsoft Defender scan, SHA-256 checksums, DPAPI/auth/licensing/entitlement/update Rust tests and clean install/launch/uninstall smoke are recorded in `RELEASE_READINESS.md` in the source repository. SmartScreen may warn; install only from the official OJP release repository, verify the published SHA-256 checksum, and never disable Windows security protections.
- **Linux:** x86_64 and ARM64 builds passed enhanced smoke (checksums, Secret Service credential round-trip, `.deb` install/desktop entry/icon/launch/database creation/uninstall, AppImage Xvfb launch) and are OpenPGP-signed/verified with the existing OJP release key.
- **Live customer billing is enabled for 11 supported markets.** Paid Professional and Business subscriptions are available inside OJP Work at the local-currency prices listed on the product page and in the policies, with GBP base prices unchanged. OJP Applications Ltd is not currently UK VAT registered; no VAT/sales tax is added while below applicable thresholds. Production licensing runs `STRIPE_MODE=live` with the founder-approved existing restricted live Stripe key, live products/prices with 11-currency `currency_options`, dedicated Customer Portal configuration `bpc_1Uq1VsBgd75dgB1C9V72XkF9` and active dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV` at `https://work-licensing.ojpapps.com/webhooks/stripe` (service version 1.1.0, deploy `dep-dcmo7hdckfvc73824d90`). Test-mode lifecycle, staging end-to-end checks and non-financial live Checkout Sessions (USD/JPY/CAD/GBP, expired unpaid) passed; **0 live charges/subscriptions/invoices** exist. The founder waived the live payment smoke test on 24 December 2026 and accepted residual risk; the first genuine transaction is monitored with rollback procedures.
- **Email sender blocker:** transactional email still authenticates/display as `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`; the requested `hello@ojpapps.com` authenticated sender remains blocked on missing Workspace SMTP/OAuth credentials. No substitute unverified sender was configured. SPF/DKIM present; DMARC `p=none`.
- **Legal policies are approved by the founder for publication (effective 24 December 2026; revised for 0.10.0).** Terms of Service, EULA, Privacy Policy and Cancellation, Refund and Support Policy are published at <https://ojpapps.com/ojp-work/terms>, `/ojp-work/eula`, `/ojp-work/privacy` and `/ojp-work/refunds`. Founder approval is **not independent professional legal review or legal advice**; unresolved items remain disclosed for legal advisers (see `LEGAL_REVIEW_STATUS.md` and the source repository's `legal/REVIEW_CHECKLIST.md`). Support contact: `hello@ojpapps.com`.
- **Browser demo is simulated** and not shipped as the desktop app. OJP Model v0.3.0-RC3 is experimental, macOS Apple Silicon only; Windows/Linux use local GGUF runners or configured cloud providers; no model weights bundled.
- **Document dependency remediation:** PDF/PPTX generation uses Python standard-library code; Pillow/ReportLab/python-pptx were removed from runtime requirements (Pillow CVE-2026-137940/GHSA-rr9w-vmjp-9cg9 had no fixed release).
- **Visibility and source:** this distribution repository and release are public; the OJP Work source repository remains private. Never commit API keys, Stripe secrets, signing keys or customer data here.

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
