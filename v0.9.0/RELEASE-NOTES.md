# OJP Work 0.9.0 — release candidate notes (PRIVATE, NOT LAUNCHED)

**Status:** private pre-release candidate rebuilt 24 December 2026 from source commit `f59cd30`. Public downloads, public repository visibility, public live billing and website download activation require explicit owner final launch approval. Legal policies are drafts for founder/legal review.

## Highlights

- Cross-platform local-first desktop workspace for macOS 11+ (Universal `x86_64`+`arm64` and separate `arm64`), Windows 10/11 x64 (NSIS per-user installer + portable ZIP), and Linux x86_64/ARM64 (AppImage, `.deb`, `.rpm`, portable `.tar.gz`).
- Eight modes, deterministic permission engine, approvals, budgets, checkpoints, local/cloud model providers, MCP integrations, document generation, cited research and scheduled workflows.
- Platform credential stores: macOS Keychain, Windows DPAPI (per-user encrypted blobs under `%LOCALAPPDATA%\OJP Work\credentials`), Linux Secret Service via `libsecret-tools`/`secret-tool`; no plaintext fallback.
- User-initiated signed updates: Ed25519-signed release manifest verification and SHA-256-verified installer download; no silent installation or background polling. Public update feed remains gated on final approval.
- Independent OJP Work accounts/subscriptions/licensing service with production Ed25519 entitlement key, 14-day offline grace, Stripe Checkout/Customer Portal/invoices/webhooks and tax controls (GBP, OJP Applications Ltd not UK VAT registered, no VAT added, `tax_behavior=unspecified`, automatic tax/tax-ID collection disabled, GB-only sales allow-list).
- Dependency remediation: Pillow, ReportLab and python-pptx were removed from runtime requirements due to Pillow CVE-2026-137940/GHSA-rr9w-vmjp-9cg9 (no patched release); PDF and PowerPoint generation now uses a standard-library writer. Runtime requirements pass `pip-audit --strict` clean.

## Included rebuilt release candidate artefacts

- **macOS Universal and arm64 DMG + ZIP** — Developer ID signed (hardened runtime + secure timestamp), **Apple notarised and stapled**, Gatekeeper accepted (`spctl` `source=Notarized Developer ID`); native smoke passed. Hashes are listed in `SHA256SUMS` and README.
- **Windows x64 NSIS installer + portable ZIP** — **unsigned under explicit founder approval** (no Authenticode certificate required; SmartScreen warning documented; never disable security protections); native build, SHA-256 checksums, Microsoft Defender scan (installer/portable/extracted executable, no threats), native Cargo tests (86/86 incl. DPAPI/auth/licensing/entitlement/update) and clean install/Start Menu/launch/SQLite database bootstrap/uninstall smoke passed.
- **Linux x86_64 and ARM64 AppImage, `.deb`, `.rpm`, `.tar.gz`** — built/tested natively on Ubuntu 24.04 x86_64 runner and arm64 native container; enhanced smoke passed Secret Service credential round-trip, clean `.deb` install/desktop validation/launch/database creation/uninstall and AppImage Xvfb launch; **OpenPGP signed and verified** with the existing OJP release key (fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`) — `SHA256SUMS-linux.txt`, detached `.asc` per artefact and public key included.
- **Signed update manifest** (`update-manifest.json` + `.sig`) with Ed25519 key `ojp-work-update-1` covering all five platform artefact keys; public feed not activated.
- **SBOM** `sbom.spdx.json` (SPDX-2.3), combined `SHA256SUMS`, per-platform `BUILD-INFO`, licence, third-party notices, Linux signing guide, changelog and draft legal review status.

## Verification summary

- Frontend: typecheck/lint clean, Vitest 140, Playwright browser demo 23, website 110 tests.
- Core: Cargo tests 86/86 natively on Windows CI, Ubuntu CI and macOS previously; rebuilt native packages passed smoke on macOS/Windows/Linux; Python sidecar 26 tests and licensing 51 tests passed (including Pillow-free document generation, proxy/monitor/backup tests).
- Packaging/signing: macOS Developer ID + Apple notarisation/stapling/Gatekeeper + smoke; Linux native x86_64/ARM64 OpenPGP signatures/checksums and enhanced smoke; Windows Defender clean, SHA-256 verified, smoke results recorded before upload.
- Security: `scan_release_secrets.py` clean over repo and release artefacts/stages; runtime Python requirements pass `pip-audit --strict`; proxy/app request-size, TLS mutation enforcement, rate limits, login lockout, admin restrictions and security headers deployed.
- Operations: Render failure notifications enabled; in-container monitoring/alerting and encrypted off-host backups verified (test alert delivered; production/staging backups emailed, retrieved via IMAP, decrypted and integrity-verified without exposing data).
- Licensing backend: staging test-mode lifecycle verified; production `STRIPE_MODE=live` with founder-approved existing shared restricted live key, live catalogue/portal and active dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV`, guarded by `OJP_BILLING_ALLOW_LIVE=false` plus server-side `OJP_BILLING_LIVE_UNTIL` fail-safe when enabled; `/health` verified and 0 live customers/subscriptions/invoices exist.

## Not yet complete / launch blockers

- **Approved single-subscription cross-platform live smoke test:** one £19.99 Professional monthly live payment verified on macOS, Windows and Linux using the same account/subscription (no duplicate Checkout), verifying webhook delivery, entitlement/licence generation, Customer Portal, cancellation and revocation, then immediate full refund and guard restoration. No live charge has been made; `LIVE_SMOKE_TEST_PLAN.md` contains the exact procedure awaiting explicit confirmation of authorised account, payment method and primary platform.
- **Founder/legal approval** of the complete `legal/` package and matching website policy pages; currently marked proposed for review, with material differences from OJP IDE/OJP AI Platform policies and unresolved legal concerns recorded in `LEGAL_REVIEW_STATUS.md` / source `legal/`.
- **Final public launch approval** is conditional on all launch gates; public release repository visibility, public live checkout, signed update feed publication and website download activation remain disabled until then.

## Support and legal

Support: **hello@ojpapps.com**. Legal policies are drafts marked proposed for founder/legal review; nothing here is legal advice or an approval to launch.
