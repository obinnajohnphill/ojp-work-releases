# OJP Work Releases

Distribution repository for **OJP Work 2.0.0** by OJP Applications Ltd.

**Status: PUBLIC RELEASE — 25 December 2026 UTC.** macOS, Windows x64 and Linux packages are published here with SHA-256 checksums, signatures and a signed update manifest. Product page and approved legal policies: <https://ojpapps.com/ojp-work/>. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (signature: `stable.json.sig`). The OJP Work proprietary source repository remains private.

## v2.0.0 release assets

All files are under [`v2.0.0/`](v2.0.0/). The verified public release (14 release artefacts) includes:

| Platform | Artifact | Size | SHA-256 | Signing status |
| --- | --- | ---: | --- | --- |
| Linux ARM64 AppImage | `OJP-Work-2.0.0-linux-arm64.AppImage` | 87,439,880 bytes | `8faecea74f861112b68b67f0eb9381148978a4859ab25ef1ca00d2e077381944` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 arm64 container build; smoke passed |
| Linux ARM64 Debian/Ubuntu package | `OJP-Work-2.0.0-linux-arm64.deb` | 10,973,328 bytes | `53998247c9094a21e20c6e3f4a262843978a4b1b5e8eb22dab40d8b377decf24` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux ARM64 RPM package | `OJP-Work-2.0.0-linux-arm64.rpm` | 10,978,569 bytes | `ed9dd9cbcf5e6547358b1181d6f40cdf297162e7011d707aecf6f82eca9fbb93` | OpenPGP signed/verified (`.asc`); package metadata verified |
| Linux ARM64 portable archive | `OJP-Work-2.0.0-linux-arm64.tar.gz` | 10,677,691 bytes | `42edc648b38d7c86f5ce0ff8018ba0baa3683cca5d6cd2c097c69218935b2e0e` | OpenPGP signed/verified (`.asc`); portable archive verified |
| Linux x86_64 AppImage | `OJP-Work-2.0.0-linux-x86_64.AppImage` | 89,598,456 bytes | `1a7fd21da9618a2046cef2b6971993cca497d48deffc7aa7d70fc511d9611c6d` | OpenPGP signed/verified (`.asc`); native Ubuntu 24.04 x86_64 container build; smoke passed |
| Linux x86_64 Debian/Ubuntu package | `OJP-Work-2.0.0-linux-x86_64.deb` | 11,130,726 bytes | `29bd4e032afb842b3792b3cb8bb1039c333a4c190888895362b3acaadbf7d728` | OpenPGP signed/verified (`.asc`); clean install/desktop/launch/DB/uninstall smoke passed |
| Linux x86_64 RPM package | `OJP-Work-2.0.0-linux-x86_64.rpm` | 11,136,004 bytes | `19d44e054f773ed8e427d3a24752addaae7a0da57889f1cfe39dd7a30dece2a9` | OpenPGP signed/verified (`.asc`); package metadata verified |
| Linux x86_64 portable archive | `OJP-Work-2.0.0-linux-x86_64.tar.gz` | 10,881,475 bytes | `2e0bba403133d7b2072cc52bb4fe3ccab077610a77c039b326ebaeecc496934b` | OpenPGP signed/verified (`.asc`); portable archive verified |
| macOS Apple Silicon DMG (arm64) | `OJP-Work-2.0.0-macos-arm64.dmg` | 13,198,897 bytes | `cf292c95ca168dcb2eff1c78ec78b568abe042469c0026ff3d65b86f0e73c88b` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Apple Silicon ZIP archive | `OJP-Work-2.0.0-macos-arm64.zip` | 11,613,424 bytes | `1d5e210d4c3139e1841d313915a9e2174228e5b19970cd60202e83019260d22c` | Same notarised/stapled arm64 app bundle |
| macOS Universal DMG (x86_64 + arm64) | `OJP-Work-2.0.0-macos-universal.dmg` | 23,812,382 bytes | `ccd6a17be43ac225b6e5d29e31cf8453f1b1918dff972907ecc0ee1fa5277db6` | Developer ID signed (hardened runtime + timestamp), Apple notarised and stapled, Gatekeeper accepted; local smoke passed |
| macOS Universal ZIP archive | `OJP-Work-2.0.0-macos-universal.zip` | 22,238,331 bytes | `d0b80652849d3f5a2e5546aa037de59f4704b54cf88cad93c0cb96d597e18a12` | Same notarised/stapled Universal app bundle |
| Windows x64 portable ZIP | `OJP-Work-2.0.0-windows-x64-portable.zip` | 10,344,103 bytes | `0d7b5b061b473903d1ae864b288292990b681b36cf4882d7b043e445545d94b3` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run in 2.0.0; SmartScreen may warn — never disable security protections |
| Windows x64 NSIS installer (current user) | `OJP-Work-2.0.0-windows-x64-setup.exe` | 9,603,972 bytes | `d0aa31f21e9d4c3bf7f5f0d514e47f5d9eb806abe68ed25c1275d38061f877bd` | **Unsigned (founder-approved public distribution; no Authenticode certificate)**; cross-compiled with cargo-xwin from tested Rust source; SHA-256 verified; native Windows Defender/tests/smoke not re-run in 2.0.0; SmartScreen may warn — never disable security protections |

**Not produced / not supported:** dedicated Intel-only macOS package (covered by the Universal build); Windows ARM64 is optional future work only and no Windows ARM64 artefact is published or advertised for 2.0.0. No Windows Authenticode signature is claimed or required under the founder-approved unsigned distribution policy. **Windows x64 2.0.0 was cross-compiled with cargo-xwin from the tested Rust source; native Windows Defender/tests/install/launch smoke were not re-run for 2.0.0 and this limitation is disclosed on the download page.** No mobile 2.0 binary is published in this release repository: Google Play production 1.0.0 is publicly available, Android 2.0.0 (versionCode 2) is submitted and in review, iOS 1.0.0 is waiting for App Store review and iOS 2.0.0 source is prepared but not uploaded or submitted.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 14 release artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — combined OpenPGP-signed Linux checksum manifest covering both x86_64 and ARM64 (also detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — combined Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in desktop builds) covering macOS arm64/Universal, Windows x64 and Linux x86_64/ARM64 AppImage installer artefacts. Signed update feed: <https://ojpapps.com/ojp-work/updates/stable.json> (1,612 bytes, SHA-256 `4c002d41d966729fb9a6fdd7b5bde90cdbf2319470b89505212a4e64d14406dd`) and `.sig` (89 bytes, SHA-256 `4a2931467b9b3eafbf74bda7289fc444b9304844cfed6ff7d61445c8205383ee`).
- `sbom.spdx.json` — SPDX-2.3 SBOM generated by Anchore Syft for the 2.0.0 source tree (2,568,828 bytes, 1052 packages, SHA-256 `9b8340d25ce90431966b726768b698edb92e127c1b8d6db20ece79b7ce84fd25`).
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`, `LEGAL_REVIEW_STATUS.md`, `RELEASE-NOTES.md`.

### Verify checksums and signatures

```bash
cd v2.0.0
shasum -a 256 -c SHA256SUMS            # macOS and Windows files
sha256sum -c SHA256SUMS-linux.txt      # Linux
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-2.0.0-linux-x86_64.AppImage.asc OJP-Work-2.0.0-linux-x86_64.AppImage
gpg --verify OJP-Work-2.0.0-linux-arm64.AppImage.asc OJP-Work-2.0.0-linux-arm64.AppImage
```

On Windows PowerShell, compare `Get-FileHash -Algorithm SHA256` for the downloaded installer/portable ZIP against `SHA256SUMS`; verify `BUILD-INFO-windows-x64.json` records the founder-approved unsigned status and do not expect an Authenticode signature. Check the public-key fingerprint matches `ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395` before trusting it. The source repository `scripts/verify_release.py` verifies checksum coverage, the signed update manifest and all Linux OpenPGP signatures.

## What is new in 2.0.0

- **OJP AI Workforce:** ten official AI employee profiles (Personal Assistant, Research Analyst, Business Manager, Credit Controller, Financial Analyst, Marketing Manager, Sales Assistant, Recruitment Assistant, Software Engineer and Document Specialist) with explicit instructions, allow-listed tools, plan gates, budgets and approval policies. Built-ins are read-only.
- **Custom AI employees:** local versioned profiles with validated tools, optional plan feature requirement, execution limits, strict/standard approvals and output format; no permission escalation over the plan entitlement.
- **Work and Team modes:** bounded multi-step objectives delegated to a selected employee with explicit approvals for consequential actions, and Business-plan sequential specialist collaboration with a reviewer consolidation step. Employee tool allow-lists and strict approvals are enforced in Rust.
- **Projects and local usage:** persistent local projects with reusable instructions/workspace context; local usage ledger for task/tool/chat tokens, tool calls and duration by employee, project and model; optional monthly token budget (0 = no cap).
- **Workflows and marketplace:** eight commercial workflow templates (weekly business performance, outstanding invoice monitoring, monthly expense analysis, document processing, competitor research, job monitoring, marketing content preparation and repository review) plus retained templates; monthly scheduling; first-party Marketplace surface with third-party publishing feature flag disabled.
- **Existing functionality preserved:** Chat, Plan, Assisted, Autonomous, Read-only, Local-only, Coding agent and Research modes, documents, research, MCP client, 27-market local-currency billing, offline Ed25519 entitlements, export/deletion controls and legacy customer pricing remain.
- **Desktop packaging:** macOS arm64 and Universal (Developer ID signed, Apple notarised/stapled, Gatekeeper accepted, smoke passed); Linux x86_64 and ARM64 native Ubuntu 24.04 container builds (OpenPGP signed/verified, enhanced smoke passed); Windows x64 cross-compiled with cargo-xwin from tested Rust source, unsigned under founder-approved policy (native Windows smoke not re-run for 2.0.0).
- **Native mobile source 2.0.0:** official AI employee catalogue, plan gating and one-shot `runEmployee` briefs in iOS/Android source, preserving identifiers and the four existing subscription products. Store state: Android 1.0.0 public, Android 2.0.0 in review, iOS 1.0.0 waiting for review, iOS 2.0.0 not uploaded/submitted yet.

## Plans and subscriptions

GBP base prices are unchanged: Community £0/£0; Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise custom by written enquiry. Every one of the 27 supported markets has a fixed local-currency price matching Stripe Checkout `currency_options`; exact local prices are published in the product page, approved Subscription Policy and source repository `TAX_CONFIGURATION.md`. Paid subscriptions are managed inside OJP Work under Account & billing using Stripe Checkout and the Customer Portal. Existing subscription product IDs and prices were preserved; no customer was migrated or repriced. Local prices are fixed per market and not converted by Adaptive Pricing for supported currencies; card issuers/Stripe may apply conversion/fees if the card currency differs.

## Live billing and verification

Production licensing at `https://work-licensing.ojpapps.com` runs service version **1.4.0** (metadata-only plan description sync for 2.0.0; live Stripe mode, 27 supported markets; deployed from licensing repository commit `46b30bb`). `/health` reports version `1.4.0`, live Stripe enabled, 27 markets, and `/api/plans` serves the updated plan descriptions. Existing Stripe/App Store/Google Play product identifiers and prices are preserved. **0 live charges, 0 live subscriptions and 0 live invoices were created for this release**; the founder's written waiver of a live payment smoke test remains in effect, with first genuine transaction monitoring and rollback documented in the source repository.

## Important caveats

- **Authenticated `hello@ojpapps.com` sender (external blocker):** emails currently authenticate/display as `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`; OAuth2 and app-password support are implemented but no Workspace credential for `hello@ojpapps.com` was available. No unverified substitute sender was used.
- **No live payment has been processed:** founder waived the live smoke test; no live charge exists; first genuine transaction is monitored with documented rollback.
- **Current international self-serve scope:** 27 supported markets; 222 restricted jurisdictions with reasons in the source repository's tax matrix. No VAT/sales tax is collected while below thresholds.
- **Legal policies are founder-approved, not independently legally reviewed** (effective 25 December 2026, revised for native mobile 1.0.0 and OJP Work 2.0.0 workforce features). Independent professional legal review has not been obtained; unresolved items and adviser handover are recorded in the source repository (`legal/REVIEW_CHECKLIST.md`, `legal/LEGAL_ADVISER_HANDOVER.md`).
- **Windows x64 unsigned under founder-approved policy and cross-compiled:** SmartScreen may warn; verify published SHA-256 checksums, install only from this official repository and never disable Windows security protections. No Authenticode certificate is claimed. Native Windows smoke/tests were not re-run for 2.0.0. Windows ARM64 is not published.
- **Server-side/background limitations:** workflows run only while the desktop app is open; there is no server-side durable task queue, OAuth connector suite, multi-user organisation/RBAC sync, branching/webhook/email-trigger workflow builder or third-party marketplace publishing; mobile has no background/tool execution. See `RELEASE-NOTES.md` and the source repository `KNOWN_LIMITATIONS.md`.
- **Visibility and source:** this distribution repository is public; OJP Work's proprietary source repository remains private. Never commit API keys, Stripe secrets, signing keys or customer data here.

## Screenshots

Browser-demo screenshots of OJP Work 2.0.0 (labels describe the simulated demo backend). Screenshots are from the labelled browser demo backend: responses, tasks, documents, licences and billing data are simulated locally.

| Home dashboard | AI Employees |
| --- | --- |
| ![Home dashboard showing active tasks, AI employees, scheduled workflows, deliverables and usage](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/home.png) | ![AI Employees catalogue showing official employee profiles and plan gates](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/employees.png) |
| **Marketplace** | **Projects** |
| ![First-party Marketplace showing official AI employees and disabled third-party publishing](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/marketplace.png) | ![Projects view showing persistent local project context](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/projects.png) |
| **Workspace and approvals** | **Automations** |
| ![Workspace showing the activity panel and a pending approval](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/workspace-chat.png) | ![Automations view with workflow templates and schedules](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/automations.png) |
| **Models** | **Tool permissions** |
| ![Models view with provider cards and verification](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/models.png) | ![Tool permissions matrix with allow, approval and deny decisions](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/permissions.png) |
| **Documents** | **Account and plans** |
| ![Documents view with generated artefacts](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/documents.png) | ![Account and plan view with entitlement and plan cards](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/account.png) |

### Agent mode menu

![Agent mode menu with Work and Team modes](https://raw.githubusercontent.com/obinnajohnphill/ojp-work-releases/main/screenshots/modes.png)
