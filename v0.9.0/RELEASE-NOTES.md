# OJP Work 0.9.0 — Public Release Notes (24 December 2026)

**Status:** Public release for macOS, Windows and Linux by OJP Applications Ltd.
**Source code:** rebuilt from source commit `f59cd30` (proprietary source repository remains private).
**Product page and approved legal policies:** <https://ojpapps.com/ojp-work/>

## Highlights

- **Cross-platform local-first desktop workspace:** macOS 11+ (Universal `x86_64` + `arm64`, plus Apple Silicon `arm64`), Windows 10/11 x64 (per-user NSIS installer and portable ZIP), and Linux x86_64/ARM64 (AppImage, `.deb`, `.rpm` and portable `.tar.gz`). No Windows ARM64 build is published for 0.9.0.
- **Eight modes:** Chat, Plan, Assisted, Autonomous, Read-only, Local-only, Coding agent and Research.
- **Approval-first agent engine:** budgets, checkpoints, retries and explicit approvals before sensitive actions; coding agent with repository-aware tools, git integration, guarded terminal execution and review-first diffs.
- **Autonomous workflows and scheduling:** local scheduled workflows with templates, run history and the same permission model as interactive tasks.
- **Local and cloud models:** local models via Ollama, LM Studio or GGUF runners on every platform, the experimental OJP Model MLX sidecar on Apple Silicon, or cloud providers (OpenAI, Anthropic, Gemini, DeepSeek, OpenRouter and custom OpenAI-compatible endpoints) with your own API key.
- **Documents, research and MCP:** local document generation, cited research library and stdio/HTTP Model Context Protocol integrations.
- **Credential security:** macOS Keychain, Windows DPAPI (per-user encryption) and Linux Secret Service via `libsecret-tools`/`secret-tool`; no plaintext credential fallback. API keys are not stored in the local database or logs.
- **Signed, user-initiated updates:** the app verifies an Ed25519-signed release manifest (`ojp-work-update-1`) and the SHA-256 digest of downloaded packages. Updates are never installed silently and there is no background update polling. Public signed feed: <https://ojpapps.com/ojp-work/updates/stable.json> and `stable.json.sig`.
- **Dependency remediation:** Pillow, ReportLab and python-pptx were removed from runtime requirements after the Pillow advisory CVE-2026-137940 / GHSA-rr9w-vmjp-9cg9 (no patched release). PDF and PowerPoint generation uses the Python standard-library writer; runtime requirements pass `pip-audit --strict` clean.

## Included release artefacts (14)

- **macOS Universal and Apple Silicon DMG + ZIP:** Developer ID signed (hardened runtime + secure timestamp), Apple notarised and stapled, Gatekeeper accepted (`spctl` = accepted, source `Notarized Developer ID`); native smoke tests passed.
- **Windows x64 NSIS installer + portable ZIP:** distributed **unsigned under explicit founder approval** (no Authenticode certificate). Native Windows x64 build, SHA-256, Microsoft Defender scan, DPAPI/native tests and clean install/launch/uninstall smoke passed. SmartScreen may warn; verify the published SHA-256 checksum, install only from this official release repository and never disable Windows security protections.
- **Linux x86_64 and ARM64 AppImage, `.deb`, `.rpm` and `.tar.gz`:** built/tested natively on Ubuntu 24.04. Enhanced smoke passed Secret Service credential round-trip, clean `.deb` install/desktop/launch/database creation/uninstall and AppImage Xvfb launch. **OpenPGP signed and verified** with the existing OJP release key (fingerprint `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395`); `SHA256SUMS-linux.txt` + `.asc`, detached `.asc` signatures per artefact and the public key are included.
- **Metadata:** combined `SHA256SUMS` (14 artefacts), per-platform `BUILD-INFO`, SPDX-2.3 SBOM (`sbom.spdx.json`), `LINUX-SIGNING.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, platform READMEs, changelog and signed update manifest (`update-manifest.json` + `.sig`).

Verify checksums and signatures before installing; see the release repository README for commands. Only install packages from the official OJP Applications Ltd release repository. Never disable operating-system security protections.

## Plans and live subscriptions (eligible UK customers)

- **Community:** free — £0 per month and £0 per year.
- **Professional:** £19.99 per month or £199.99 per year.
- **Business:** £39.99 per month or £399.99 per year.
- **Enterprise:** custom by enquiry to <mailto:hello@ojpapps.com>.

Paid subscriptions are managed inside OJP Work under **Account & billing** using Stripe Checkout and the Stripe Customer Portal. Prices are in GBP. **Paid subscriptions are initially available to eligible customers in the United Kingdom (GB) only.** OJP Applications Ltd is not currently UK VAT registered, so no VAT is added and no VAT invoice or VAT number is issued. Local documents, conversations and history remain accessible on every plan; clearing a licence or returning to Community does not delete local workspaces.

The full Stripe test-mode lifecycle passed before launch (Checkout £19.99/tax 0, webhooks, subscription lifecycle, portal, entitlement token verification, cancellation/revocation and refund flows). Before public launch, live Stripe connectivity, restricted credentials, active products/prices (two products, four GBP prices, `tax_behavior=unspecified`, automatic tax/tax-ID collection disabled), Customer Portal configuration and the dedicated live webhook endpoint (`we_1Uq9UJBgd75dgB1CbrrR9keV`, 11 events at `https://work-licensing.ojpapps.com/webhooks/stripe`) were verified using non-financial operations. The founder waived a live payment smoke test on 24 December 2026 and accepted residual risk; **no live charge was made before public launch**. The first genuine live customer transaction is monitored with alerting and rollback procedures.

## Legal

Approved policies effective **24 December 2026**:

- Terms of Service: <https://ojpapps.com/ojp-work/terms>
- End User Licence Agreement: <https://ojpapps.com/ojp-work/eula>
- Privacy Policy: <https://ojpapps.com/ojp-work/privacy>
- Cancellation, Refund and Support Policy: <https://ojpapps.com/ojp-work/refunds>

Approval was given by the founder of OJP Applications Ltd for publication subject to accuracy against the implemented product and agreed commercial terms. **Founder approval is not independent professional legal review or legal advice.** Unresolved points remain disclosed for legal advisers in `LEGAL_REVIEW_STATUS.md` and the maintained legal checklist in the source repository.

## Known limitations

- **No live payment has yet been processed at the moment of release.** The founder waived the live payment smoke test; test-mode lifecycle and live non-financial configuration checks passed. Residual launch risk is accepted and the first live transaction is monitored.
- Account deletion and data-export requests are email-only in 0.9.0 (no self-serve UI); self-service account deletion is not provided. Local files must be removed on the device separately.
- Windows builds are unsigned and may trigger SmartScreen warnings. No Windows ARM64 build is published.
- OJP Model v0.3.0-RC3 is experimental, macOS Apple Silicon only; Windows and Linux use local GGUF runners (for example Ollama or LM Studio) or configured cloud providers. Model weights are not bundled. Python 3.10+ is required only for optional document helpers and the OJP Model sidecar.
- The browser demo is simulated and not part of the desktop release.
- Paid subscriptions are UK-only (GB) with no VAT added pending international digital-services tax review.
- In-app browser automation, background update daemons, parallel multi-agent swarms and production SSO/central administration are not implemented in 0.9.0.

Support: **hello@ojpapps.com**. Legal and privacy contact: **hello@ojpapps.com**.
