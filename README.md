# OJP Work Releases

Distribution repository for **OJP Work 0.9.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 24 December 2026.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v0.9.0 release assets

All files are under [`v0.9.0/`](v0.9.0/). The verified public release (14 release artefacts) includes:

| Artifact | File | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-0.9.0-linux-arm64.AppImage` | 87,357,960 bytes | `131cc4556ccd1333625f8f13f1b3d413ca5f30fa03d2f9edc260bf6c8561013c` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-0.9.0-linux-arm64.deb` | 10,883,648 bytes | `cc8fb2c729d226bade2c086a5456d69ec3e282bee88b1c30e477f1613f842eb1` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux ARM64 RPM package | `OJP-Work-0.9.0-linux-arm64.rpm` | 10,889,107 bytes | `1473d786db51b7738fcf27b4ebd892a3ac3257f32b8eef5c702596dd4f4b3d81` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux ARM64 portable archive | `OJP-Work-0.9.0-linux-arm64.tar.gz` | 10,592,792 bytes | `08e0dc907c037ded4be84c2292e3ae4745677e0d627597968995d7d0750bc71e` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 AppImage | `OJP-Work-0.9.0-linux-x86_64.AppImage` | 89,512,440 bytes | `5e733002ad820fc2a636588f27b6b2001184b7ba0c2e094f6ad115b31f626106` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-0.9.0-linux-x86_64.deb` | 11,040,570 bytes | `29ef570c5f43c42d60d21c849f0064f41a9176792ea0edb78a277acf6541ca30` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 RPM package | `OJP-Work-0.9.0-linux-x86_64.rpm` | 11,043,656 bytes | `b60856898bf92faaa17fe332dd769d4d96899e9a2524283a4f127d48acc4c903` | OpenPGP signed/verified with OJP release key (`.asc`) |
| Linux x86_64 portable archive | `OJP-Work-0.9.0-linux-x86_64.tar.gz` | 10,791,798 bytes | `7017a963a2c477f85ce64e43206e8ea91abf83aac4690fdae018fcb63549296e` | OpenPGP signed/verified with OJP release key (`.asc`) |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-0.9.0-macos-arm64.dmg` | 13,142,168 bytes | `df9c206336a375b9b9c6ba20ca64a808d73cdcf7fc69a45c3d0d797de53fd892` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| macOS Apple Silicon ZIP application archive | `OJP-Work-0.9.0-macos-arm64.zip` | 11,529,268 bytes | `93554962b16bd04a615cf50c468006bb9b02c192c4506c4ea970de3494f6cc22` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-0.9.0-macos-universal.dmg` | 23,624,296 bytes | `4ee1c3224d29c6b41ab743d8a0687b84a3eec51281be4b76c57f3c5bfc68eb0c` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| macOS Universal ZIP application archive | `OJP-Work-0.9.0-macos-universal.zip` | 22,060,860 bytes | `333aeab1501b4e690326065ffb7b653ddf31906941430ee514a39f42a40ed153` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted |
| Windows x64 portable ZIP | `OJP-Work-0.9.0-windows-x64-portable.zip` | 10,356,093 bytes | `58e72f98a2ef6b37f1ea9bed69aee730ac1a9f9486b0756eba5ec8d49e8f299b` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; SHA-256, Defender scan and native smoke verified; SmartScreen may warn — never disable security protections |
| Windows x64 NSIS installer (current user) | `OJP-Work-0.9.0-windows-x64-setup.exe` | 9,538,035 bytes | `fedc94e3592295002f9458eece830f7c8e727c2e1f2e3e4c119e42b3e0230e34` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; SHA-256, Defender scan and native smoke verified; SmartScreen may warn — never disable security protections |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build; `lipo` confirms `x86_64 arm64`); Windows ARM64 is a future enhancement only and no Windows ARM64 artefact is published or advertised for 0.9.0. No Windows Authenticode signature is claimed or required under the founder-approved unsigned distribution policy.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering both x86_64 and ARM64 (also detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. The public signed update feed is activated at <https://ojpapps.com/ojp-work/updates/stable.json> with signature <https://ojpapps.com/ojp-work/updates/stable.json.sig>.
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the rebuilt source release.
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v0.9.0
shasum -a 256 -c SHA256SUMS            # macOS and Windows files
sha256sum -c SHA256SUMS-linux.txt      # Linux
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-0.9.0-linux-x86_64.AppImage.asc OJP-Work-0.9.0-linux-x86_64.AppImage
gpg --verify OJP-Work-0.9.0-linux-arm64.AppImage.asc OJP-Work-0.9.0-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` for the downloaded installer/portable ZIP against `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records the founder-approved unsigned status and do not expect an Authenticode signature. Check the public-key fingerprint matches `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395` before trusting it. The source repository `scripts/verify_release.py` verifies checksum coverage, the signed update manifest and all Linux OpenPGP signatures.

## Important caveats

- **macOS:** both Universal and arm64 apps/DMGs are Developer ID signed (hardened runtime + timestamp), Apple notarised, stapled and Gatekeeper accepted (`spctl` = `accepted`, `source=Notarized Developer ID`); native smoke tests passed.
- **Windows:** builds are unsigned under explicit founder approval; native Windows x64 build, Defender scan, SHA-256 checksums, DPAPI/auth/licensing/entitlement/update tests and clean install/launch/uninstall smoke are recorded in `RELEASE_READINESS.md` in the source repository. SmartScreen may warn; install only from the official OJP release repository, verify the published SHA-256 checksum, and never disable Windows security protections.
- **Linux:** native x86_64 and ARM64 builds passed enhanced smoke (checksums, Secret Service credential round-trip, `.deb` install/desktop entry/icon/launch/database creation/uninstall, AppImage Xvfb launch) and are OpenPGP-signed/verified with the existing OJP release key. CI signing secrets are now configured in protected environments; local custodian signing/verification was also performed.
- **Live customer billing is enabled for eligible UK customers.** Paid Professional (£19.99/month or £199.99/year) and Business (£39.99/month or £399.99/year) subscriptions are available inside OJP Work to customers in the United Kingdom (GB) only, in GBP, with no VAT added (OJP Applications Ltd is not currently UK VAT registered). Production licensing runs `STRIPE_MODE=live` with the founder-approved existing restricted live Stripe key, live products/prices, dedicated Customer Portal configuration `bpc_1Uq1VsBgd75dgB1C9V72XkF9` and active dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV` at `https://work-licensing.ojpapps.com/webhooks/stripe`. Non-financial live Stripe connectivity, credentials, pricing, portal and webhook configuration were verified before launch and the full Stripe test-mode lifecycle passed. The founder waived a live payment smoke test on 24 December 2026 and accepted residual risk; **no live charge was made before public launch**. See `RELEASE-NOTES.md` and the approved legal policies for terms, cancellation and refunds.
- **Legal policies are approved by the founder for publication (effective 24 December 2026).** Terms of Service, EULA, Privacy Policy and Cancellation, Refund and Support Policy are published at <https://ojpapps.com/ojp-work/terms>, `/ojp-work/eula`, `/ojp-work/privacy` and `/ojp-work/refunds`. Founder approval is **not independent professional legal review or legal advice**; unresolved items remain disclosed for legal advisers (see `LEGAL_REVIEW_STATUS.md` and the source repository's `legal/REVIEW_CHECKLIST.md`). Support contact: `hello@ojpapps.com`.
- **Browser demo is simulated** and not shipped as the desktop app. OJP Model v0.3.0-RC3 is experimental, macOS Apple Silicon only; Windows/Linux use local GGUF runners or configured cloud providers; no model weights bundled.
- **Document dependency remediation:** PDF/PPTX generation uses Python standard-library code; Pillow/ReportLab/python-pptx were removed from runtime requirements (Pillow CVE-2026-137940/GHSA-rr9w-vmjp-9cg9 had no fixed release).
- **Visibility and source:** this distribution repository and release are public; the OJP Work source repository remains private. Never commit API keys, Stripe secrets, signing keys or customer data here.

## Screenshots

Browser-demo screenshots of OJP Work 0.9.0. Screenshots are from the labelled browser demo backend: responses, tasks, documents, licences and billing data are simulated locally.

| Workspace and approvals | Account and plans |
| --- | --- |
| ![Workspace showing the activity panel and a pending run_command approval](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/workspace-chat.png) | ![Account and plan view with entitlement and plan cards](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/account.png) |
| **Automations** | **Models** |
| ![Automations view with scheduled workflows and templates](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/automations.png) | ![Models view with provider cards and OJP Model RC3 verification](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/models.png) |
| **Tool permissions** | **Documents** |
| ![Tool permissions matrix with allow, approval and deny decisions](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/permissions.png) | ![Documents view with generated artefacts](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/documents.png) |

### Agent mode menu

![Agent mode menu](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/modes.png)
