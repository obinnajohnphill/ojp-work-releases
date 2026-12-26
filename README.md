# OJP Work Releases

Distribution repository for **OJP Work 2.3.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 26 December 2026 UTC.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v2.3.0 release assets

All files are under [`v2.3.0/`](v2.3.0/). The verified public release (14 release artefacts) includes:

| Platform | Artifact | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-2.3.0-linux-arm64.AppImage` | 88,459,784 bytes | `6d0e0a1b569a682cd840401c9d080a4299e3baeee31a9ef890005cb542ea889a` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 arm64 container build; smoke passed |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-2.3.0-linux-arm64.deb` | 12,162,522 bytes | `436d29a946fa263c7fe2fae52edf7786899790ad48c7cc6d1095d6c605fa0587` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux ARM64 RPM package | `OJP-Work-2.3.0-linux-arm64.rpm` | 12,167,867 bytes | `4c50f9d69d5641bf3b17a488e1de6c130cf941a69e2f3f3947ee79d63dedc00c` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux ARM64 portable archive | `OJP-Work-2.3.0-linux-arm64.tar.gz` | 11,811,063 bytes | `8865249221dba84eb9a5b78ff119decfecf7c1d2282306dd4cc5e1f7ca178d4d` | OpenPGP signed/verified (`.asc`); portable archive verified |
| Linux x86_64 AppImage | `OJP-Work-2.3.0-linux-x86_64.AppImage` | 90,683,896 bytes | `fc965b05d2d8d134fd4469ac55aae8c9ca710fda3bbd579f41d544175cb73b36` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 x86_64 container build; smoke passed |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-2.3.0-linux-x86_64.deb` | 12,359,250 bytes | `40c6e1769177b2215bbacd0a30b3e98473a3f7b33a62bf57f565e66a112e586b` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux x86_64 RPM package | `OJP-Work-2.3.0-linux-x86_64.rpm` | 12,364,978 bytes | `64acbc2bf7c52dc474a20a97f4a02d73d4d9f279cca99b9651f701c43988b580` | OpenPGP signed/verified (`.asc`); metadata verified |
| Linux x86_64 portable archive | `OJP-Work-2.3.0-linux-x86_64.tar.gz` | 12,082,354 bytes | `43e902e52d9771afa053dc5f8ae1cf07a6d6867bc234589f09979a8080812d84` | OpenPGP signed/verified (`.asc`); portable archive verified |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-2.3.0-macos-arm64.dmg` | 14,366,144 bytes | `a6bd41f5fac3948089287696e35358df9e34832967bd9df008ef8a498d90d127` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Apple Silicon ZIP archive | `OJP-Work-2.3.0-macos-arm64.zip` | 12,785,569 bytes | `ec1d2a175e1201f2fb8f7e2073494f6f4c7945b1d65f1544cb9b28c61e15d53f` | Same notarised/stapled arm64 app bundle |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-2.3.0-macos-universal.dmg` | 26,207,692 bytes | `dc561e8eabbea071782ba1e50357bf35a36eb6910c6660bcd95635e29f27fe0c` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Universal ZIP archive | `OJP-Work-2.3.0-macos-universal.zip` | 24,642,728 bytes | `c0dcea63a37c4cd592cec63169e5310dd45222148cf671dcc9b2c63b0de54a93` | Same notarised/stapled Universal app bundle |
| Windows x64 portable ZIP | `OJP-Work-2.3.0-windows-x64-portable.zip` | 12,059,968 bytes | `cb60da43d05fc0116b03faba3e04065088c49cf2c7b25ec28586907254a18132` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.3.0; SmartScreen may warn |
| Windows x64 NSIS installer (current user) | `OJP-Work-2.3.0-windows-x64-setup.exe` | 10,757,217 bytes | `5dd125678733e2969dc29cfd972bb34ee37ebf87d02c5ed9656613aaa739e098` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run for 2.3.0; SmartScreen may warn |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build); Windows ARM64 is not published. **Windows x64 2.3.0 was cross-compiled with cargo-xwin from the tested Rust source; native Windows Defender/tests/install/launch smoke were not re-run for 2.3.0 and this limitation is disclosed on the download page.** No mobile 2.3.0 binary is published here: native mobile source is 2.1.0. Google Play Developer API reports Android 2.1.0 (versionCode 3) `PUBLISHED` on the production track (inspected 25 December 2026; earlier 2.0.0 remains an earlier published version code); App Store Connect reports iOS 2.1.0 build 3 `WAITING_FOR_REVIEW` (not yet publicly available until Apple approves/releases it). Server-side tasks, OAuth connectors, organisation client sync and third-party marketplace publishing remain disabled or deferred and are not claimed live.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering x86_64 and ARM64 (plus detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (1,613 bytes, SHA-256 `bd808566e0d90f29f1175125cffe97bda6d1e09f7aa5a027febae21798596cdd`) and `.sig` (89 bytes, SHA-256 `a7ae782520d1730c3bd665d6e083d70bd5482b07f807d96728fd8065dac2df82`), version `2.3.0`, published_at `2026-12-26T00:05:28Z`.
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the 2.3.0 source tree (2,573,245 bytes, 1052 packages, SHA-256 `1097ab620aa55257620cb5c4854da264119f8fb91abb407bc2127c9964373587`).
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v2.3.0
shasum -a 256 -c SHA256SUMS
sha256sum -c SHA256SUMS-linux.txt
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-2.3.0-linux-x86_64.AppImage.asc OJP-Work-2.3.0-linux-x86_64.AppImage
gpg --verify OJP-Work-2.3.0-linux-arm64.AppImage.asc OJP-Work-2.3.0-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` with `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records founder-approved unsigned status.

## What is new in 2.3.0

- **Execution lifecycle reliability:** explicit validated 19-state lifecycle (`Created`, `Queued`, `Validating`, `Planning`, `Running`, `Executing tool`, `Waiting for model`, `Waiting for approval`, `Waiting for external dependency`, `Retrying`, `Paused`, `Verifying`, `Finalising`, `Completed`, `Partially completed`, `Failed`, `Timed out`, `Cancelled`, `Interrupted`) with persisted transitions, phases, heartbeats/leases, retries, structured errors and outcome JSON (migration v7 preserves all history).
- **Reliable completion delivery:** every terminal outcome writes a deterministic closure assistant message in the same transaction as terminal status/events and emits `message://created`; the open conversation shows the final report live and reconciles lost events/restarts from SQLite. Retry preserves prior closure messages.
- **Deterministic fallback/partial outcomes:** reports and Outcome sections are assembled from verified execution records when no model report exists, showing status, completed timestamp, duration, steps, succeeded/failed operations, verified deliverables, limitations and next actions; all-failed tool runs become `Partially completed` instead of false `Completed`.
- **Python 3.9 document fix:** fixed the document helper f-string syntax error so PDF/Markdown/TXT/HTML/CSV/JSON/LaTeX creation works with macOS system Python 3.9; verified deliverables now recorded.
- **Protocol and loop convergence:** tolerant parser for local-model reply variants, redacted raw reply previews, 2-error protocol ceiling, repeated tool-call loop detection, model-call/task/tool deadlines, immediate cancellation (benchmark 800.7 ms → 1.0 ms).
- **Recovery and operations:** heartbeat/lease watchdog recovers stale workers to `Interrupted` without touching live workers; startup recovery preserves history/operations and closes approvals; structured errors have ids/categories/explanations/retryability/correlation ids; new Retry/Resume controls.
- **Complexity routing/performance:** simple tasks skip the planning model call and use tighter bounds (benchmark simple scenarios 3→2 model calls); context history bounded; unsuitable/embedding models rejected with explanation; never silently switches to a chargeable provider.
- **Validation evidence:** 145 Rust unit tests + 72 stress/failure-injection runs + 108-run 12-scenario benchmark (before/after JSON in `benchmarks/`), 176 Vitest, 27 Playwright e2e, 255 Python tests; macOS signed/notarised, Linux OpenPGP-signed, Windows cross-compiled unsigned founder-approved (native Windows smoke not re-run and disclosed).
- **Mobile status:** Android 2.1.0 (3) reported `PUBLISHED` by Google Play Developer API; iOS 2.1.0 build 3 `WAITING_FOR_REVIEW` (not public until Apple approves/releases). Existing accounts, prices, product IDs, modes, workspaces, conversation histories and legal terms preserved.

## Plans and subscriptions

GBP base prices are unchanged: Community £0; Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise by enquiry. The 27 supported markets retain fixed local-currency prices matching Stripe Checkout `currency_options`. Existing subscription product IDs and prices were preserved; no customer was migrated or repriced. Licensing service remains 1.5.0.
