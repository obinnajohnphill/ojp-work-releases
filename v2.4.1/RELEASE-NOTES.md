# OJP Work 2.4.1 — Windows installer correction and capability registry

**Release:** https://github.com/obinnajohnphill/ojp-work-releases/releases/tag/v2.4.1

## Why 2.4.1 was required

Native Windows validation of the public 2.4.0 release (GitHub `windows-latest`)
found that `OJP-Work-2.4.0-windows-x64-setup.exe` installed a stale **0.11.0**
Windows executable and registry metadata: the local cross-build staging script
selected the first `*.exe` in the NSIS output directory, where both old and new
installers were present. The 2.4.0 portable ZIP did contain the 2.4.0 binary.
The immutable 2.4.0 release remains published for audit; users must use 2.4.1.

## Fixed in 2.4.1

- Windows packaging now selects the exact versioned NSIS installer
  (`OJP Work_2.4.1_x64-setup.exe`); the built executable and installer embed
  PE `FileVersion`/`ProductVersion` 2.4.1. `scripts/package_windows.ps1` now
  selects the exact versioned installer or newest output.
- Embeds signed OJP ecosystem registry **2026.12.26.2**: adds OJP Vision 0.1.0,
  OJP Reranker 0.1.0 and experimental OJP Mobile 0.6B/1.7B distributions; adds
  native Linux x86_64 30B IQ2_M CPU evidence.
- Capability-specific OJP routing roles (`vision`, `embedding`, `reranker`)
  never fall back to a text-only chat model; unavailable capability fails safely.
  Vision input UI is not yet implemented in OJP Work 2.4.1.
- All platforms rebuilt from source commit
  `8376dfd3f9d0f4d438f5292b79ccfdf3a2ea9359` (docs follow-up).

## Platforms and verification

- macOS arm64 + Universal: Developer ID signed, Apple notarised, stapled, Gatekeeper accepted, smoke passed; upgrade 2.3.0 → 2.4.1 migrated schema 7 → 8, migrated `ollama` default to `ojp-auto`, preserved workspace and marker file.
- Linux x86_64 + ARM64: native Ubuntu 24.04 builds, OpenPGP signed/verified, smoke passed.
- Windows x64: unsigned founder-approved build with PE version 2.4.1; native Windows install/upgrade/launch/uninstall/Defender validation results are recorded in the final remediation report and release QA.
- Signed Ed25519 update manifest and `SHA256SUMS` published; update feed points to 2.4.1.

## Disclosed limitations

- No OJP-managed hosted inference service is deployed; mobile OJP Auto still requires a reachable user/operator OJP AI Engine.
- OJP Mobile 0.6B/1.7B artefacts are experimental published files; native Android/iOS runtime integration and physical-device validation are not yet shipped.
- OJP Vision 0.1.0 is verified on macOS arm64 via OJP AI Engine/AI Platform 1.2.0; OJP Work does not yet provide image-input UI.
- External providers remain opt-in only; no silent external fallback.
