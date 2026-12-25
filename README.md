# OJP Work Releases

Distribution repository for **OJP Work 2.2.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 25 December 2026 UTC.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v2.2.0 release assets

All files are under [`v2.2.0/`](v2.2.0/). The verified public release (14 release artefacts) includes:

| Platform | Artifact | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-2.2.0-linux-arm64.AppImage` | 88,349,192 bytes | `a301c8132f3d8a09563f91c93de42af53230ec4033400bdf23a406e1590a04a8` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 arm64 container build; smoke passed |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-2.2.0-linux-arm64.deb` | 12,040,024 bytes | `4a964f6bd7cc56b45131909f6958ca3cf304eae0f6bbd305604aa24abc918a44` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux ARM64 RPM package | `OJP-Work-2.2.0-linux-arm64.rpm` | 12,045,266 bytes | `58b00ab1b2a0c8b8942d67af10a17315261d16d41bf2ab3f9b76fdc6cc08dd86` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux ARM64 portable archive | `OJP-Work-2.2.0-linux-arm64.tar.gz` | 11,698,108 bytes | `bc626148c8c57593e3c01f4a9e624b2a8d5f95812b4df8baa6556f34156dea20` | OpenPGP signed/verified (`.asc`); portable archive verified |
| Linux x86_64 AppImage | `OJP-Work-2.2.0-linux-x86_64.AppImage` | 90,565,112 bytes | `ce83ea3a7e8e0d27c3a246ea685bcc33d9aafa5d7a593c5944595ed4949a234e` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 x86_64 container build; smoke passed |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-2.2.0-linux-x86_64.deb` | 12,232,464 bytes | `f2cf381bda2de7b8a27aba1dcbf91bdf8968c359a99adf54c4b5b7914dba42a9` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux x86_64 RPM package | `OJP-Work-2.2.0-linux-x86_64.rpm` | 12,237,680 bytes | `c25665bafbd44e04bf11518c8e3db2ffb4039dfef326a47552cc83652014ebd9` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux x86_64 portable archive | `OJP-Work-2.2.0-linux-x86_64.tar.gz` | 11,957,496 bytes | `8be6a44da59e498963e03bccb684345c2386fef20d48db35be9aecdf1679a4cf` | OpenPGP signed/verified (`.asc`); portable archive verified |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-2.2.0-macos-arm64.dmg` | 14,239,023 bytes | `8ddc9d8c7731b1ff77c3308e2ad459e56260e269bf5646852da974411b91b021` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Apple Silicon ZIP archive | `OJP-Work-2.2.0-macos-arm64.zip` | 12,671,970 bytes | `9817e147a0435c856c8b53acd9efa426fd0a5a77decbc131b275777b52a3a436` | Same notarised/stapled arm64 app bundle |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-2.2.0-macos-universal.dmg` | 25,970,394 bytes | `693778108d75767d7701210e34cdadf2aa219d35346f092816798cc6ef8582c6` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Universal ZIP archive | `OJP-Work-2.2.0-macos-universal.zip` | 24,399,465 bytes | `50e0797e7847bbd95b38b3c9b4b0943d1c0337f7a5b9090a989b12f6a03131e4` | Same notarised/stapled Universal app bundle |
| Windows x64 portable ZIP | `OJP-Work-2.2.0-windows-x64-portable.zip` | 11,895,921 bytes | `4bb62cba7aef47ab0b71c1836dd285af6df930e4127655341fd2206c0e3a8ba9` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.2.0; SmartScreen may warn |
| Windows x64 NSIS installer (current user) | `OJP-Work-2.2.0-windows-x64-setup.exe` | 10,667,019 bytes | `ea6ea2f4ec2a4c6f869a7a6cdecfa85549f030704e26d92acfc0212ce0f28589` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.2.0; SmartScreen may warn |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build); Windows ARM64 is not published. **Windows x64 2.2.0 was cross-compiled with cargo-xwin from the tested Rust source; native Windows Defender/tests/install/launch smoke were not re-run for 2.2.0 and this limitation is disclosed on the download page.** No mobile 2.2.0 binary is published here: native mobile source is 2.1.0. Android 2.0.0 remains publicly available on Google Play (178 countries/regions) and Android 2.1.0 (versionCode 3) was uploaded to production and submitted for review; iOS 2.1.0 build 3 was uploaded, processed VALID and submitted for App Review on 25 December 2026 (`WAITING_FOR_REVIEW`) after withdrawing the pending 2.0.0 build 2 submission, and is not yet publicly available. Server-side tasks, OAuth connectors, organisation client sync and third-party marketplace publishing remain disabled or deferred and are not claimed live.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering x86_64 and ARM64 (plus detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (1,613 bytes, SHA-256 `acf0d88fb013df7108beab88f17cc0651e610a482d033b8e110f75312bced765`) and `.sig` (89 bytes, SHA-256 `989b516aef7f2d7debcfbfd4a1b7290391a7febf9792ccd1c9253f6c6321cf5c`), version `2.2.0`, published_at `2026-12-25T19:58:20Z`.
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the 2.2.0 source tree (2,547,774 bytes, 1052 packages, SHA-256 `106544b9a5dbf5cb4d1535aa301785ecb6f207c51cfed742af089007e3073ceb`).
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v2.2.0
shasum -a 256 -c SHA256SUMS
sha256sum -c SHA256SUMS-linux.txt
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-2.2.0-linux-x86_64.AppImage.asc OJP-Work-2.2.0-linux-x86_64.AppImage
gpg --verify OJP-Work-2.2.0-linux-arm64.AppImage.asc OJP-Work-2.2.0-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` with `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records founder-approved unsigned status.

## What is new in 2.2.0

- **Crash fix:** resolved the automated-service/background task crash caused by calling `tokio::spawn` from a synchronous Tauri command without a Tokio runtime context; added a safe runtime fallback, changed release builds to `panic = "unwind"` and contained task/workflow/chat panics with visible failed states and local diagnostics.
- **Workspace management:** full create/edit/validate/default/archive/restore/remove workspace lifecycle with description, instructions and default model; automatic default workspace at `Documents/OJP Work/Workspaces/Personal` (app-data fallback); archiving/removing never deletes files; database migration v6; documents saved into the active workspace `artifacts` folder.
- **Conversation continuity:** clickable conversation history, search/rename/pin/workspace filter/archive/restore/delete, Markdown export, restoration of workspace/model/mode/project/employee/task/messages/attachments/deliverables with loading/error/retry, and continuation in place with bounded prior chat/agent context.
- **Local diagnostics:** sanitised local panic/event logs with 2 MB rotation and Settings-triggered JSON export under `exports/`, excluding conversation content and credentials; no automatic upload. Privacy Notice updated for 2.2.0 workspace/diagnostic accuracy.
- **Mobile 2.1.0 source:** app-private local workspace management, default provisioning, legacy data migration and workspace instructions on iOS (build 3) and Android (versionCode 3); Android 2.0.0 remains public with Android 2.1.0 submitted for review; iOS 2.1.0 build 3 submitted for App Review (`WAITING_FOR_REVIEW`, not public).
- **Packaging/verification:** macOS arm64 + Universal Developer ID signed/notarised/stapled/Gatekeeper accepted/smoke tested; Linux x86_64/ARM64 OpenPGP-signed/smoke tested; Windows x64 cross-compiled, unsigned founder-approved (native smoke not re-run and disclosed); checksum/OpenPGP/update-manifest/secret-scan verification passed.
- **Limitations:** server-side tasks not activated in production; OAuth connectors/third-party marketplace framework-only/disabled; organisation sync UI and mobile background/remote execution not implemented; `hello@ojpapps.com` Workspace sender and independent legal review remain external blockers; live payment smoke founder-waived with no live charge; native Windows 2.2.0 verification unavailable/disclosed.

## Plans and subscriptions

GBP base prices are unchanged: Community £0; Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise by enquiry. The 27 supported markets retain fixed local-currency prices matching Stripe Checkout `currency_options`. Existing subscription product IDs and prices were preserved; no customer was migrated or repriced. Licensing service remains 1.5.0.
