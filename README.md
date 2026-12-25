# OJP Work Releases

Distribution repository for **OJP Work 2.1.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 25 December 2026 UTC.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v2.1.0 release assets

All files are under [`v2.1.0/`](v2.1.0/). The verified public release (14 release artefacts) includes:

| Platform | Artifact | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-2.1.0-linux-arm64.AppImage` | 87,521,800 bytes | `f0f39b6c8fdaf98cf7f39a105e31788dfa02b7b3789928bad47d589b81bd79bb` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 arm64 container build; smoke passed |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-2.1.0-linux-arm64.deb` | 11,070,314 bytes | `cfe4d48d3f76a066af9a073a2029fa21cddc4df7c64446c66e1e920eba17c00b` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux ARM64 RPM package | `OJP-Work-2.1.0-linux-arm64.rpm` | 11,075,433 bytes | `03393dc42b5286b1b9410959b3956242ae5d922b6d41a722ff120a1ba783ac8e` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux ARM64 portable archive | `OJP-Work-2.1.0-linux-arm64.tar.gz` | 10,772,952 bytes | `806cd3106dfba878207ddbd84b81d5b7aeaa5e443bb54d99e65ed257f926c0c4` | OpenPGP signed/verified (`.asc`); portable archive verified |
| Linux x86_64 AppImage | `OJP-Work-2.1.0-linux-x86_64.AppImage` | 89,696,760 bytes | `dff5f42268c35293e4fb8adfa4ec4dcefb3c14872bcacb0947a6c805d72cfca9` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 x86_64 container build; smoke passed |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-2.1.0-linux-x86_64.deb` | 11,234,734 bytes | `1580ca33ffb30f16bed22b2dd9d4f8bb2980b2e671172be946ea38b1ea6d895e` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux x86_64 RPM package | `OJP-Work-2.1.0-linux-x86_64.rpm` | 11,240,169 bytes | `af131a42160610ef07382e8cb9499fa066cde07d5b1685bebf3dacfa56f7f922` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux x86_64 portable archive | `OJP-Work-2.1.0-linux-x86_64.tar.gz` | 10,986,723 bytes | `55212b1a4f03c3ccc1e35ba8b2a34868ca51dda2a81c3166a35bd8fdc4af2851` | OpenPGP signed/verified (`.asc`); portable archive verified |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-2.1.0-macos-arm64.dmg` | 13,308,844 bytes | `17a41ec20ab4be8e21be2d20b37fac1b625e4b684d9a96e7a0bb1a78ad327fde` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Apple Silicon ZIP archive | `OJP-Work-2.1.0-macos-arm64.zip` | 11,722,769 bytes | `9926f0d508e2dd3f6efde2dc47f3b9b7a6a50eed7bf3b0a00bfb61a8f1d5c0bc` | Same notarised/stapled arm64 app bundle |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-2.1.0-macos-universal.dmg` | 24,010,186 bytes | `0426902bae871cf84b6dae89200e33baf41026e04395482fbdb8681fe20d2450` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Universal ZIP archive | `OJP-Work-2.1.0-macos-universal.zip` | 22,437,846 bytes | `253341f88c49c4c5033655885a6a362d778393474badf8603f84364f6fbf3b26` | Same notarised/stapled Universal app bundle |
| Windows x64 portable ZIP | `OJP-Work-2.1.0-windows-x64-portable.zip` | 10,443,378 bytes | `b9cd3681f877e4e83ccf80e81cfec7f2a8cabd2bf779133166bf57e58ae808b3` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.1.0; SmartScreen may warn |
| Windows x64 NSIS installer (current user) | `OJP-Work-2.1.0-windows-x64-setup.exe` | 9,674,249 bytes | `5ae2eccefe5ea0fd581215bb38aa02771a192a1ed9d2b2553f0d6e7d5f837ed4` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.1.0; SmartScreen may warn |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build); Windows ARM64 is not published. **Windows x64 2.1.0 was cross-compiled with cargo-xwin from the tested Rust source; native Windows Defender/tests/install/launch smoke were not re-run for 2.1.0 and this limitation is disclosed on the download page.** No mobile 2.1.0 binary is published here: Android 2.0.0 (2) is approved and publicly available on Google Play (178 countries/regions; public listing version 2.0.0 updated 25 December 2026); the earlier iOS 1.0.0 review submission was withdrawn and replaced by iOS 2.0.0 build 2, which was uploaded, processed and submitted for App Review at 2026-12-25T16:55:40Z (WAITING_FOR_REVIEW; not yet publicly available). Server-side tasks, OAuth connectors, organisation client sync and third-party marketplace publishing remain disabled or deferred and are not claimed live.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering x86_64 and ARM64 (plus detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (1,612 bytes, SHA-256 `d346890f116087702311db7ccb907acb7fa6baa59ff70be6348ed98462ae544b`) and `.sig` (89 bytes, SHA-256 `235f09107c54e5ca1f87e20498f07f161bb9739d6087b29e1597365a0e56fe36`), version `2.1.0`, published_at `2026-12-25T16:24:52Z`.
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the 2.1.0 source tree (2,568,828 bytes, 1052 packages, SHA-256 `c07eed5cfcaea4bf71ce4c78fb99184dad4a5035b245d13fc6a3a505d342d6b7`).
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v2.1.0
shasum -a 256 -c SHA256SUMS
sha256sum -c SHA256SUMS-linux.txt
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-2.1.0-linux-x86_64.AppImage.asc OJP-Work-2.1.0-linux-x86_64.AppImage
gpg --verify OJP-Work-2.1.0-linux-arm64.AppImage.asc OJP-Work-2.1.0-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` with `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records founder-approved unsigned status.

## What is new in 2.1.0

- **Parallel Team mode:** validated dependency DAG; independent specialist branches run concurrently as child tasks with partitioned shared token/tool/time budgets, cancellation propagation and a reviewer consolidation step.
- **Structured workflow v2 engine:** agent, condition and approval steps; parallel `dependsOn` branches; safe condition/when guards; approval checkpoints; version snapshots/restore; duplicate; JSON import/export; run cancellation; signed HMAC webhook/event trigger injection with replay protection; OS credential-store webhook secrets; new customer enquiry, email classification/drafting and parallel business review templates.
- **Backend service 1.5.0:** organisations/RBAC APIs (six roles, invitations, ownership transfer, resource grants, audit/export/usage), durable server-task queue/worker API disabled by default behind `OJP_SERVER_TASKS_ENABLED=false`, encrypted per-task credentials, and backend foundations (disabled by default) for OAuth connectors and third-party marketplace developer/moderation/sandbox-ledger infrastructure. Existing plans, product IDs, prices and 27-market billing are unchanged.
- **Desktop packaging:** macOS arm64 + Universal Developer ID signed/notarised/stapled/Gatekeeper accepted/smoke tested; Linux x86_64/ARM64 OpenPGP-signed/smoke tested; Windows x64 cross-compiled, unsigned founder-approved (native smoke not re-run and disclosed).
- **Limitations:** server-side tasks are not activated in production; no closed-app tool execution/server tool loop; OAuth connectors/third-party marketplace are framework-only/disabled; organisation sync UI and mobile remote/background execution are not implemented; transactional email Workspace sender and independent legal review remain external blockers; Android 2.0.0 is public on Google Play (178 countries/regions; listing version 2.0.0 updated 25 December 2026); iOS 2.0.0 build 2 is submitted for App Review and not yet public.

## Plans and subscriptions

GBP base prices are unchanged: Community £0; Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise by enquiry. The 27 supported markets retain fixed local-currency prices matching Stripe Checkout `currency_options`. Existing subscription product IDs and prices were preserved; no customer was migrated or repriced.
