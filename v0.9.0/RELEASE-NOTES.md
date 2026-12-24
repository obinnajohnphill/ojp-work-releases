# OJP Work 0.9.0 — release candidate notes (PRIVATE, NOT LAUNCHED)

**Status:** private staging release candidate. Public downloads, public repository visibility and live customer billing require explicit owner launch approval. Apple notarisation, Windows/Linux x86_64 native packaging/signing and legal review are not complete.

## Highlights

- Cross-platform desktop workspace: macOS 11+ (Universal `x86_64`+`arm64`, plus separate Apple Silicon build), Windows 10/11 x64 packaging (NSIS current-user installer + portable ZIP prepared; native build/Authenticode pending), Linux x86_64/ARM64 (Ubuntu 22.04/24.04, Debian 12 and mainstream distros; AppImage/.deb/.rpm/tar.gz).
- Eight modes, deterministic permission engine, approvals, checkpoints, local/cloud model providers, MCP integrations, document generation, cited research, scheduled workflows and local-first SQLite storage.
- Platform credential stores: macOS Keychain, Windows DPAPI (per-user encrypted blobs under `%LOCALAPPDATA%\OJP Work`), Linux Secret Service via `libsecret-tools`/`secret-tool`; no plaintext fallback.
- Signed updates: user-initiated Ed25519-signed release manifest verification + SHA-256 verified installer download; no silent install/background polling.
- Independent OJP Work accounts/subscriptions licensing service with production Ed25519 entitlement key, offline 14-day grace, Stripe Checkout/Customer Portal/invoices/webhooks and tax controls (GBP, not VAT registered, no VAT added, `tax_behavior=unspecified`, automatic tax/tax-ID disabled, GB-only sales pending international tax review).
- Shared OJP licensing host architecture unchanged (`licensing.ojpapps.com` shared binary untouched); OJP Work staging/production run as host-isolated processes via existing paid Render service.

## Included candidate artefacts

See `BUILD-INFO.txt` / `README.md` for exact sizes, checksums and signing status. Built assets include:

- macOS Universal and arm64 DMG + ZIP — **Developer ID signed (hardened runtime + timestamp), NOT notarised** (Apple notary credentials pending).
- Linux ARM64 AppImage, `.deb`, `.rpm`, `.tar.gz` — **OpenPGP signed and verified** with the existing OJP release key; built/tested natively in Ubuntu 24.04 arm64 container (84 Rust, 26 sidecar pytest, 46 licensing pytest passed; 15s Xvfb/dbus AppImage launch smoke passed).
- Signed `update-manifest.json` (Ed25519, `ojp-work-update-1`) covering built platforms; public update feed not activated.
- Combined `SHA256SUMS`, signed Linux manifest and detached `.asc` signatures, public release key, per-platform `BUILD-INFO`, licence, third-party notices, Linux signing guide and changelog.

## Not yet complete / launch blockers

- Apple notarisation and stapling for macOS apps/DMGs (`spctl` currently `Unnotarized Developer ID`).
- Windows x64 native build/install/launch/uninstall/DPAPI tests and Authenticode signing certificate; optional Windows ARM64 native runner.
- Linux x86_64 native packages and repeatable CI OpenPGP signing secrets; optional Linux ARM64 CI runner.
- Production live Stripe cutover: dedicated live webhook endpoint `we_1Uq9UJBgd75dgB1CbrrR9keV` is registered at `https://work-licensing.ojpapps.com/webhooks/stripe` (11 events) with its dedicated signing secret stored in Render secret env `OJP_WORK_PROD_LIVE_STRIPE_WEBHOOK_SECRET`; the existing shared `OJP Licensing – Production` restricted live key was assessed via non-financial API probes and is unsuitable for OJP Work runtime reuse (account-wide Products/Prices/Subscriptions/Refunds/Coupons/Webhook/Billing Portal Configuration write permissions and isolation risk). A separate least-privilege OJP Work runtime key is required, followed by the owner-approved single-subscription cross-platform live smoke test with immediate cancel/refund. Production remains guarded test mode (`stripe_mode=test`, `live_payments_enabled=false`).
- Founder/legal review of Terms, EULA, Privacy, Acceptable Use/AI Disclosure and Refund/Support policies (currently marked proposed); website multi-OS download activation/deployment.
- Final public launch/release-repository visibility approval, edge monitoring/rate limiting/backups and final clean-machine verification on native macOS/Windows/Linux desktops.

## Verification summary

- Vitest 140 passed; Playwright browser demo 23 passed; `pnpm typecheck`/lint/build pass.
- Rust: 86 tests passed on macOS; 84 tests passed in native Linux ARM64 container; Windows DPAPI test compiled for native Windows CI; Windows `platform`/`secrets` modules type-checked for `x86_64-pc-windows-msvc`.
- Python: 26 sidecar + 46 licensing tests passed on macOS and in Linux ARM64 container.
- Secret scan passed (repo + staged artefacts); release assembly/checksums/update-manifest signature/Linux OpenPGP verification passed.
- Production Stripe non-financial verification: existing shared restricted live key permissions probed without creating objects; OJP Work live products/prices/portal configs verified active/unchanged; existing shared webhook untouched; dedicated OJP Work live webhook registered/readback enabled; 0 live customers/subscriptions/invoices; production/staging `/health` remain guarded test mode.
- Website preparation branch (local, not deployed): 110 tests passed; multi-OS detection and download matrix remain gated (`approved: false`).

## Support and legal

Support: **hello@ojpapps.com**. Policies are drafts marked proposed for founder/legal review; nothing here is legal advice or an approval to launch.
