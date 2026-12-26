# OJP Work 2.4.0 — OJP Sovereign AI Ecosystem

Published 26 December 2026 by OJP Applications Ltd. Source build commit: `b5f9160`
(desktop 2.4.0 source; mobile companion commit `1ac3e41`). Public release tag `v2.4.0`.

**Powered by OJP Model. OJP Models by default. External models by choice.**

## What is new

- **OJP Auto is the default** (`ojp-auto::auto`). Automatic model selection and
  fallback use only verified OJP Model-family deployments recorded in the signed
  OJP ecosystem model registry (registry `2026.12.26.1`, schema 1.0).
- **Signed registry verification and refresh.** The embedded signed registry
  (`src-tauri/resources/ojp-model-registry.json` + `.sig`) is verified with the
  pinned Ed25519 key; `refresh_model_registry` fetches
  `https://ojpapps.com/ojp-model/registry.json` and `.sig`, rejects invalid
  signatures, policy or older versions, and caches verified updates with audit
  logging.
- **OJP-only automatic fallback.** `ojp-ai-model-0.8.0` (OJP-adapted Qwen3 8B
  Q4_K_M, Apache-2.0) is the practical fast/general/local default;
  `ojp-model-v0.3.2-rc1` (experimental Muse Glimmer 1.5 30B IQ2_M, text-only) is
  eligible for advanced reasoning only on eligible macOS arm64 ≥18 GiB. No
  verified OJP vision model, dedicated OJP reranker weights or OJP-managed remote
  inference service exists; vision requests fail safely and never call external
  providers.
- **Explicit external-provider consent.** External providers are disabled by
  default. DB schema v8 preserves explicit external choices and credentials while
  migrating legacy defaults to OJP Auto. External enablement, discovery, testing
  and use require explicit policy (`allow-external`), enablement flag and
  per-provider consent. No external provider is silently enabled.
- **Routing provenance and reliability:** task classification, capability and
  hardware eligibility, routing metadata in tasks/events/messages, and the 2.3.0
  execution reliability engine (19-state lifecycle, live completion delivery,
  structured outcomes/errors, cancellation, watchdog recovery and document helper
  fix) remain in force.
- **Mobile companion source 2.4.0** (iOS build 5; Android versionCode 4) adds
  on-device signed registry verification, OJP Auto routing to the configured OJP
  AI Engine, OJP-only fallback and explicit external consent. Mobile inference
  topology and limitations: no desktop-scale on-device model and no OJP-managed
  hosted inference service are deployed; see https://ojpapps.com/mobile/ or the
  OJP Work website product status.

## Signing and integrity

- macOS arm64 and Universal DMGs/ZIPs: Developer ID signed with hardened runtime
  and secure timestamps, notarised by Apple, stapled, Gatekeeper accepted and
  smoke-tested locally.
- Linux x86_64 and ARM64 AppImage/deb/rpm/tar.gz: built natively in Ubuntu 24.04
  containers, OpenPGP signed/verified (fingerprint
  `ECD39471972E02C97FA953C9795F4FCD02840395`), smoke-tested for clean
  install/launch/DB creation/credential store/uninstall.
- Windows x64 installer and portable ZIP: unsigned under the founder-approved
  distribution policy (no Authenticode certificate); cross-compiled with
  cargo-xwin from tested Rust source. **Not run on a native Windows host for
  2.4.0**; SmartScreen may warn and native Windows Defender/smoke verification
  remains an external dependency.
- `SHA256SUMS` covers all 14 artefacts; `SHA256SUMS-linux.txt` + `.asc` covers
  Linux; `update-manifest.json` + Ed25519 `.sig` covers five platform entries;
  `sbom.spdx.json` is an SPDX 2.3 SBOM of the desktop source commit.

## Install

- macOS: open the Universal DMG (Apple Silicon + Intel) or arm64 DMG, drag
  OJP Work to Applications.
- Windows: run `OJP-Work-2.4.0-windows-x64-setup.exe` or use the portable ZIP.
- Linux: run the AppImage, install the `.deb`/`.rpm`, or unpack the `.tar.gz`.

Existing accounts, workspaces, conversations, subscriptions, product IDs and
27-market pricing are preserved. OJP Work never silently falls back to a
chargeable external provider. Automatic updates verify the Ed25519-signed
manifest and SHA-256; the previous 2.3.0 release remains available for rollback.
