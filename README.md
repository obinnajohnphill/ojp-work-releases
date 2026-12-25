# OJP Work Releases

Distribution repository for **OJP Work 2.2.1** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 25 December 2026 UTC.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v2.2.1 release assets

All files are under [`v2.2.1/`](v2.2.1/). The verified public release (14 release artefacts) includes:

| Platform | Artifact | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-2.2.1-linux-arm64.AppImage` | 88,349,192 bytes | `e1eb059e1a1ffcf4f24563cff6599315ac6dee6d29fc1f0592e4fd73a720ef45` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 arm64 container build; smoke passed |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-2.2.1-linux-arm64.deb` | 12,042,562 bytes | `891266e2fb6fe888942b72ec9f9c6d843f46acaf3390ed737c848fc642011229` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux ARM64 RPM package | `OJP-Work-2.2.1-linux-arm64.rpm` | 12,047,855 bytes | `b3e3cd27b7c27fbff7067b896dd6e35f29507fc72710c7ef8cb8ca5be8041dfe` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux ARM64 portable archive | `OJP-Work-2.2.1-linux-arm64.tar.gz` | 11,700,528 bytes | `6e7da808932311ce07f8e33792eb917a2811fb803c31174233197bac87d695ea` | OpenPGP signed/verified (`.asc`); portable archive verified |
| Linux x86_64 AppImage | `OJP-Work-2.2.1-linux-x86_64.AppImage` | 90,569,208 bytes | `475dda9ff0ff6c2c8f77a88053b62ccb8d50ad5e8eb5bdd7d0443da627367f89` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 x86_64 container build; smoke passed |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-2.2.1-linux-x86_64.deb` | 12,236,064 bytes | `f37c0e9dfceafb78b238dabdc067655b2aa1c125cda5608da2ce44bdfd412a5a` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux x86_64 RPM package | `OJP-Work-2.2.1-linux-x86_64.rpm` | 12,241,038 bytes | `2e177750eb253d0ee6c5e0773b50c255fa6750ef1205af084160a330c6b79a06` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux x86_64 portable archive | `OJP-Work-2.2.1-linux-x86_64.tar.gz` | 11,962,328 bytes | `5cdab3e74e24d53f91ff434cea0a534a17b640acca8cb791662f5c800b1ad546` | OpenPGP signed/verified (`.asc`); portable archive verified |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-2.2.1-macos-arm64.dmg` | 14,276,902 bytes | `46caf557ca63e2a7c88c9821c916ad13bc57d550d88d03396400d2590e08ff17` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Apple Silicon ZIP archive | `OJP-Work-2.2.1-macos-arm64.zip` | 12,707,227 bytes | `d2a5dded696f26f9a0f3d05209cd5f6bdef92913cb7e0a899942a4bb6ca9e238` | Same notarised/stapled arm64 app bundle |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-2.2.1-macos-universal.dmg` | 25,974,894 bytes | `7012857cd012aadd74ed070ff8f7aaf4b6c58c35996acd90995ae289aab43811` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Universal ZIP archive | `OJP-Work-2.2.1-macos-universal.zip` | 24,402,766 bytes | `3f75578d723e8042d715ece053f0c16b3d0b668c54f825e9d29c9017921a782e` | Same notarised/stapled Universal app bundle |
| Windows x64 portable ZIP | `OJP-Work-2.2.1-windows-x64-portable.zip` | 11,898,604 bytes | `6d02f6c1680341d7908eda6c4d010785907bfc0d91fae8069a7c48450d7294a0` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.2.1; SmartScreen may warn |
| Windows x64 NSIS installer (current user) | `OJP-Work-2.2.1-windows-x64-setup.exe` | 10,671,306 bytes | `b602ee656bb7b2e444f2c36f60dab1f28c4d94eaebfd2780bd632b2eac336d08` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.2.1; SmartScreen may warn |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build); Windows ARM64 is not published. **Windows x64 2.2.1 was cross-compiled with cargo-xwin from the tested Rust source; native Windows Defender/tests/install/launch smoke were not re-run for 2.2.1 and this limitation is disclosed on the download page.** No mobile 2.2.1 binary is published here: native mobile source is 2.1.0. Android 2.0.0 remains publicly available on Google Play (178 countries/regions) and Android 2.1.0 (versionCode 3) was uploaded to production and submitted for review; iOS 2.1.0 build 3 was uploaded, processed VALID and submitted for App Review on 25 December 2026 (`WAITING_FOR_REVIEW`) after withdrawing the pending 2.0.0 build 2 submission, and is not yet publicly available. Server-side tasks, OAuth connectors, organisation client sync and third-party marketplace publishing remain disabled or deferred and are not claimed live.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering x86_64 and ARM64 (plus detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (1,613 bytes, SHA-256 `781bdd3b6246bbce31cf8c1a12b60a9ef10253b1fdf86908b78390260b73d0d0`) and `.sig` (89 bytes, SHA-256 `d7dad1ffae9dc794d067f0ab0a1478fa4c298ccacb63a5071d104ba9a9eb4a12`), version `2.2.1`, published_at `2026-12-25T21:43:27Z`.
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the 2.2.1 source tree (2,547,774 bytes, 1052 packages, SHA-256 `43b18e7cf20c0abceca133b090870483ef8408c8bc957a946065f454d3700225`).
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v2.2.1
shasum -a 256 -c SHA256SUMS
sha256sum -c SHA256SUMS-linux.txt
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-2.2.1-linux-x86_64.AppImage.asc OJP-Work-2.2.1-linux-x86_64.AppImage
gpg --verify OJP-Work-2.2.1-linux-arm64.AppImage.asc OJP-Work-2.2.1-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` with `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records founder-approved unsigned status.

## What is new in 2.2.1

- **Agent workspace/tools hotfix (2.2.1):** opening legacy/archived conversations no longer clears the active/default workspace; task creation, resume and legacy conversations resolve/attach the active/default workspace; workspace root `.` listing/search works; orphaned `Created` tasks recover to `Paused` at startup.
- **Crash fix:** resolved the automated-service/background task crash caused by calling `tokio::spawn` from a synchronous Tauri command without a Tokio runtime context; added a safe runtime fallback, changed release builds to `panic = "unwind"` and contained task/workflow/chat panics with visible failed states and local diagnostics.
- **Workspace management:** full create/edit/validate/default/archive/restore/remove workspace lifecycle with description, instructions and default model; automatic default workspace at `Documents/OJP Work/Workspaces/Personal` (app-data fallback); archiving/removing never deletes files; database migration v6; documents saved into the active workspace `artifacts` folder.
- **Conversation continuity:** clickable conversation history, search/rename/pin/workspace filter/archive/restore/delete, Markdown export, restoration of workspace/model/mode/project/employee/task/messages/attachments/deliverables with loading/error/retry, and continuation in place with bounded prior chat/agent context.
- **Local diagnostics:** sanitised local panic/event logs with 2 MB rotation and Settings-triggered JSON export under `exports/`, excluding conversation content and credentials; no automatic upload. Privacy Notice updated for 2.2.0 workspace/diagnostic accuracy.
- **Mobile 2.1.0 source:** app-private local workspace management, default provisioning, legacy data migration and workspace instructions on iOS (build 3) and Android (versionCode 3); Android 2.0.0 remains public with Android 2.1.0 submitted for review; iOS 2.1.0 build 3 submitted for App Review (`WAITING_FOR_REVIEW`, not public).
- **Packaging/verification:** macOS arm64 + Universal Developer ID signed/notarised/stapled/Gatekeeper accepted/smoke tested; Linux x86_64/ARM64 OpenPGP-signed/smoke tested; Windows x64 cross-compiled, unsigned founder-approved (native smoke not re-run and disclosed); checksum/OpenPGP/update-manifest/secret-scan verification passed.
- **Limitations:** server-side tasks not activated in production; OAuth connectors/third-party marketplace framework-only/disabled; organisation sync UI and mobile background/remote execution not implemented; `hello@ojpapps.com` Workspace sender and independent legal review remain external blockers; live payment smoke founder-waived with no live charge; native Windows 2.2.1 verification unavailable/disclosed.

## Plans and subscriptions

GBP base prices are unchanged: Community £0; Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise by enquiry. The 27 supported markets retain fixed local-currency prices matching Stripe Checkout `currency_options`. Existing subscription product IDs and prices were preserved; no customer was migrated or repriced. Licensing service remains 1.5.0.
