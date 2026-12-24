# OJP Work 0.9.0 — release candidate notes (PRIVATE, NOT LAUNCHED)

**Status:** private pre-release candidate. Public downloads, public repository visibility, public live billing and website download activation require explicit owner final launch approval. Legal policies are drafts for founder/legal review.

## Highlights

- Cross-platform local-first desktop workspace for macOS 11+ (Universal `x86_64`+`arm64` and separate `arm64`), Windows 10/11 x64 (NSIS per-user installer + portable ZIP), and Linux x86_64/ARM64 (AppImage, `.deb`, `.rpm`, portable `.tar.gz`).
- Eight modes, deterministic permission engine, approvals, budgets, checkpoints, local/cloud model providers, MCP integrations, document generation, cited research and scheduled workflows.
- Platform credential stores: macOS Keychain, Windows DPAPI (per-user encrypted blobs under `%LOCALAPPDATA%\OJP Work\credentials`), Linux Secret Service via `libsecret-tools`/`secret-tool`; no plaintext fallback.
- User-initiated signed updates: Ed25519-signed release manifest verification and SHA-256-verified installer download; no silent installation or background polling. Public update feed remains gated on final approval.
- Independent OJP Work accounts/subscriptions/licensing service with production Ed25519 entitlement key, 14-day offline grace, Stripe Checkout/Customer Portal/invoices/webhooks and tax controls (GBP, OJP Applications Ltd not UK VAT registered, no VAT added, `tax_behavior=unspecified`, automatic tax/tax-ID collection disabled, GB-only sales allow-list).

## Included release candidate artefacts

- **macOS Universal and arm64 DMG + ZIP** — Developer ID signed (hardened runtime + secure timestamp), **Apple notarised and stapled**, Gatekeeper accepted (`spctl` `source=Notarized Developer ID`); native smoke passed. Notarised hashes are listed in `SHA256SUMS` and the repository README.
- **Windows x64 NSIS installer + portable ZIP** — **unsigned under explicit founder approval** (no Authenticode certificate required; SmartScreen warning documented; never disable security protections); native build, SHA-256 checksums, Microsoft Defender scan (installer/portable/extracted executable, no threats), native Cargo tests (86/86 incl. DPAPI/auth/licensing/entitlement/update) and clean install/Start Menu/launch/SQLite database bootstrap/uninstall smoke passed (recorded in `RELEASE_READINESS.md` in the source repository).
- **Linux x86_64 and ARM64 AppImage, `.deb`, `.rpm`, `.tar.gz`** — built/tested natively on Ubuntu 24.04 x86_64 runner and arm64 native container; enhanced smoke passed Secret Service credential round-trip, clean `.deb` install/desktop validation/launch/database creation/uninstall and AppImage Xvfb launch; **OpenPGP signed and verified** with the existing OJP release key (fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`) — `SHA256SUMS-linux.txt`, detached `.asc` per artefact and public key included.
- **Signed update manifest** (`update-manifest.json` + `.sig`) with Ed25519 key `ojp-work-update-1` covering all five platform artefact keys; public feed not activated.
- **SBOM** `sbom.spdx.json` (SPDX-2.3, Anchore Syft 1.42.3), combined `SHA256SUMS`, per-platform `BUILD-INFO`, licence, third-party notices, Linux signing guide, changelog and draft legal review status.

## Verification summary

- Frontend: typecheck/lint clean, Vitest 140, Playwright browser demo 23, website 110 tests.
- Core: Cargo tests 86/86 on macOS, Linux and native Windows (includes Windows DPAPI round-trip/no-plaintext test and workspace path-separator normalisation); Python sidecar 26 tests, licensing service 46 tests.
- Packaging/signing: macOS Developer ID + Apple notarisation/stapling/Gatekeeper + smoke; Linux native x86_64/ARM64 OpenPGP signatures/checksums and enhanced smoke; Windows Defender clean, SHA-256 verified, smoke results recorded before upload.
- Security: `scan_release_secrets.py` clean over repo and release artefacts/stages; dependency/licence/advisory scans run in CI.
- Licensing backend: staging test-mode lifecycle fully verified (real Workspace SMTP/IMAP, Checkout £19.99/tax 0, signed webhook, invoice, production-key entitlement, portal). Production is live in `STRIPE_MODE=live` using the founder-approved existing shared restricted live key, live catalogue/portal and active dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV`, with `OJP_BILLING_ALLOW_LIVE=false` checkout guard; production `/health` verified and 0 live customers/subscriptions/invoices exist.

## Not yet complete / launch blockers

- **Approved single-subscription cross-platform live smoke test:** one £19.99 Professional monthly live payment verified on macOS, Windows and Linux using the same account/subscription (no duplicate Checkout), verifying webhook delivery, entitlement/licence generation, Customer Portal, cancellation and revocation, then immediate full refund and guard restoration. No live charge has been made; `LIVE_SMOKE_TEST_PLAN.md` contains the exact procedure awaiting explicit approval.
- **Founder/legal approval** of the complete `legal/` package (Terms, EULA, Privacy Notice, Acceptable Use/AI Disclosure, Subscription/Refund/Support Policy, review checklist) and matching website policy pages; currently marked proposed for review.
- **Final public launch approval:** enable public live checkout (after smoke/guard), publish the signed update feed, deploy the website branch with `downloadMatrix.approved=true`, and make `ojp-work-releases` public only when explicitly approved.
- Optional automation/coverage not required for this UK-only launch: protected CI Linux signing/update-manifest secrets (local custodian signing/verification performed), Windows ARM64 native build (self-hosted runner), edge WAF/monitoring/off-host backups.

## Support and legal

Support: **hello@ojpapps.com**. Legal policies are drafts marked proposed for founder/legal review; nothing here is legal advice or an approval to launch.
