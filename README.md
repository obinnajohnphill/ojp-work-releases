# OJP Work Releases

Public release artefacts for OJP Work (macOS, Windows, Linux) from OJP Applications Ltd.

## Latest desktop release: OJP Work 2.4.1 (26 December 2026)

OJP Work 2.4.1 corrects the 2.4.0 Windows setup packaging defect (2.4.0 setup
contained a stale 0.11.0 installer) and embeds signed OJP ecosystem registry
**2026.12.26.2**. Desktop 2.4.1 is published for macOS arm64/Universal (Developer
ID signed, notarised, stapled), Linux x86_64/ARM64 (OpenPGP signed, smoke-tested)
and Windows x64 (unsigned founder-approved NSIS installer, native Windows
validation). Mobile 2.4.0 Android (versionCode 4) is published on Google Play;
iOS 2.4.0 build 5 remains WAITING_FOR_REVIEW and is not public.

- Release: https://github.com/obinnajohnphill/ojp-work-releases/releases/tag/v2.4.1
- Signed update feed: https://ojpapps.com/ojp-work/updates/stable.json
- 2.4.0 remains immutable for audit; users should upgrade to 2.4.1.

## Previous release: OJP Work 2.4.0 — OJP Sovereign AI Ecosystem

Distribution repository for **OJP Work 2.4.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 26 December 2026 UTC.** macOS, Windows x64 and Linux packages are published with SHA-256 checksums, signatures and a signed update manifest. Product page: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`).

**Powered by OJP Model. OJP Models by default. External models by choice.** OJP Auto is the default and automatically routes/falls back only to verified OJP Model-family deployments recorded in the signed OJP ecosystem registry (`2026.12.26.1`). External providers require explicit user consent/policy and are never automatically selected.

## v2.4.0 release assets

All files are under [`v2.4.0/`](v2.4.0/).

| Platform | Artifact | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-2.4.0-linux-arm64.AppImage` | 88,517,128 bytes | `0f0e1405da514bd128171903a6a13913572996b3749aa204b00ce6ded9c954f4` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| Linux ARM64 Debian package | `OJP-Work-2.4.0-linux-arm64.deb` | 12,220,314 bytes | `801ef2c41858fa3ac4ae65f06ed3d4f4f7bb0717fc601fddccd319840d52602c` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| Linux ARM64 RPM package | `OJP-Work-2.4.0-linux-arm64.rpm` | 12,225,678 bytes | `0793a5b3b37ce41b54b51cd13ce78302026b610ca4b5ea0be203d39a5f3256b6` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| Linux ARM64 portable archive | `OJP-Work-2.4.0-linux-arm64.tar.gz` | 11,872,139 bytes | `5e910453a0e4ea280a2b26283f3f29a9620badecbc414c05cbb77ba8f5877281` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| Linux x86_64 AppImage | `OJP-Work-2.4.0-linux-x86_64.AppImage` | 90,728,952 bytes | `0f20d2b9f6dc89647f67450438e1d1163dc7b309cb165b777205201aee7c9626` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| Linux x86_64 Debian package | `OJP-Work-2.4.0-linux-x86_64.deb` | 12,422,432 bytes | `fb720a89a97066291b03c61d883b7449a141fc00e5e0b33d355772b307e93c1a` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| Linux x86_64 RPM package | `OJP-Work-2.4.0-linux-x86_64.rpm` | 12,428,282 bytes | `6e626cda0ae6d86fdcc3ddc503838fd76b8777fd924c0d6d5f83cbd86a154d4e` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| Linux x86_64 portable archive | `OJP-Work-2.4.0-linux-x86_64.tar.gz` | 12,143,054 bytes | `1cc0e3107d7c67d9ed07a524bb2ec732336a097b42c18b1ee1f4d7a91e40ea11` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 container build; smoke passed |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-2.4.0-macos-arm64.dmg` | 14,403,389 bytes | `27e4438b8951f23791199bc9645314bdf8b06dfab203958ad202b3e04d700b05` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; smoke passed |
| macOS Apple Silicon ZIP (arm64) | `OJP-Work-2.4.0-macos-arm64.zip` | 12,829,803 bytes | `a141488cb635f881cd5529cf66270fc60a5771fd37e60771e91ce27522f5c542` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; smoke passed |
| macOS Universal DMG | `OJP-Work-2.4.0-macos-universal.dmg` | 26,291,835 bytes | `a0e735e0c77696388bff60e9643b4b5a4ffbe56425a983abd7b65828b80e038b` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; smoke passed |
| macOS Universal ZIP | `OJP-Work-2.4.0-macos-universal.zip` | 24,732,953 bytes | `0cfd95841797bf8cf21ad7b31f025ec03af4c9dedc0284ea346a0083e584e947` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; smoke passed |
| Windows x64 portable ZIP (unsigned) | `OJP-Work-2.4.0-windows-x64-portable.zip` | 12,133,551 bytes | `b726c8d0c6ae323f160698cd31ddd6d5d28f7ab9b75ed5e68d261e27d4d4cdfa` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin; native Windows Defender/smoke not available for 2.4.0 |
| Windows x64 NSIS installer (unsigned) | `OJP-Work-2.4.0-windows-x64-setup.exe` | 9,551,854 bytes | `a06a51a2d7dee5373619b51f42f5ce837eb625baec278b650399cea15a63343b` | **Unsigned (founder-approved; no Authenticode certificate)**; cross-compiled with cargo-xwin; native Windows Defender/smoke not available for 2.4.0 |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by Universal); Windows ARM64 is not published. Windows x64 2.4.0 is cross-compiled with cargo-xwin and native Windows verification is not claimed. Mobile 2.4.0 iOS build 5 and Android versionCode 4 are submitted through their store processes; check <https://ojpapps.com/ojp-work/> for verified store availability. Server-side tasks, OAuth connectors, organisation client sync, third-party marketplace and third-party automatic AI fallback remain disabled or deferred.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering x86_64 and ARM64 (detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`) covering 5 platform entries; published_at `2026-12-26T20:48:19Z`. Signed website feed: <https://ojpapps.com/ojp-work/updates/stable.json>.
- `sbom.spdx.json` — SPDX-2.3 SBOM of desktop build source commit `b5f9160`.
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v2.4.0
shasum -a 256 -c SHA256SUMS
sha256sum -c SHA256SUMS-linux.txt
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-2.4.0-linux-x86_64.AppImage.asc OJP-Work-2.4.0-linux-x86_64.AppImage
```

## What is new in 2.4.0

- OJP Auto default (`ojp-auto::auto`), signed OJP ecosystem registry verification and refresh, OJP-only automatic routing/fallback, explicit external-provider consent and schema v8 migration preserving explicit user choices.
- Signed registry `2026.12.26.1` lists `ojp-ai-model-0.8.0` (OJP-adapted Qwen3 8B), experimental `ojp-model-v0.3.2-rc1` (text-only 30B) and `ojp-embedding-0.1.0` (OJP-distributed BGE-M3). No verified OJP vision model, dedicated reranker weights or OJP-managed hosted inference service is claimed.
- Retains the 2.3.0 execution engine reliability improvements and measured evidence.

## Rollback

Previous verified release `v2.3.0` remains available at tag `v2.3.0` (and is not overwritten).
