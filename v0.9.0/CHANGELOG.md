# Changelog

All notable changes are documented here. Versions follow semantic versioning; 0.9.x is a commercial release candidate.

## [Unreleased] — Stripe subscription integration (feature branch)

### Added

- Independent OJP Work billing service in `services/licensing/app.py`: account registration/login/logout with PBKDF2-HMAC-SHA256 password hashing and hashed 30-day sessions; SQLite tables for accounts, sessions, checkouts, subscriptions, webhook events and token issuance.
- Official Stripe Python SDK integration for customer creation (idempotent), Checkout Sessions (subscription mode, automatic tax, server-controlled redirect URLs, metadata and idempotency), Customer Portal sessions, invoices and webhook signature verification.
- Server-side plan-to-price mapping environment variables for a dedicated OJP Work product and four GBP prices, with client price/customer/URL tampering ignored, customer reuse, pending-checkout reuse, expired-checkout release and duplicate active subscription prevention.
- Dedicated Stripe webhook handling with SDK signature verification, event deduplication, retry-safe rollback, out-of-order protection, cross-product isolation (OJP IDE/OJP AI Platform events ignored) and subscription lifecycle support (checkout, upgrade, downgrade, renewal, failed payment, action required, trial, cancel at period end, deletion).
- Transactional email module (`services/licensing/emailer.py`) reusing the existing OJP Applications Ltd Google Workspace SMTP identity (`hello@ojpapps.com`): registration confirmation, email verification/resend, single-use password reset, password-change confirmation, subscription activation/cancellation and licence-expiration notices; memory/file transports for tests and secret-safe failure logging.
- Account email verification/resend and password reset/change endpoints with hashed single-use expiring tokens, enumeration protection, rate limits, hosted confirmation/reset pages and email verification gating for Checkout/Portal.
- Desktop Rust commands and OS credential-store session storage: `register_account`, `login_account`, `logout_account`, `get_account`, `resend_verification_email`, `request_password_reset`, authenticated `start_checkout`, `refresh_entitlement`, `open_billing_portal`.
- AccountView account card with sign-in/registration forms, unverified email notice/resend, forgot-password flow, signed-in identity, subscription status/interval/renewal/cancellation/trial details, payment-failure notice, billing history, portal launch, sign-out and sign-in gating for paid plan actions; browser-demo account simulation and E2E coverage.
- Multiple OJP Work product support (Professional and Business products) so the dedicated Customer Portal can offer plan upgrades/downgrades without Stripe's same-product billing-interval conflict; admin account revocation endpoints.
- Dedicated production Ed25519 key pair generated outside the repository (key ID `ojp-work-prod-1`); release builds embed the production public key from `src-tauri/resources/production_license_public_key.txt`, debug builds retain dev keys/test helpers; `scripts/package_macos.sh` exports the public key and production licensing URL; Rust token lifetime/grace bounds added.
- Deployment and operations assets: root-context `services/licensing/Dockerfile` with non-root user and healthcheck, root `.dockerignore`, reference `services/licensing/render.yaml`, SQLite online backup/restore scripts with integrity checks, structured JSON logging with sanitised paths (no verification/reset tokens in access logs) and `services/licensing/OPERATIONS.md` runbook covering monitoring, backups, key custody/rotation/revocation/compromise and email operations.
- Real Stripe test-mode lifecycle verified (test sandbox only): two test products/four test prices, dedicated non-default test portal configuration, browser Checkout with test card, `stripe listen` signed webhooks, activation, invoices, portal UI upgrade/downgrade/cancellation, test-clock renewal and failed-payment/grace flow, production-key token verification in Python and Rust, revocation; test data and IDs recorded in `STRIPE_INTEGRATION.md`.
- Documentation: updated `STRIPE_INTEGRATION.md`, `STRIPE_PRODUCTION_APPROVAL.md`, `SUBSCRIPTIONS.md`, `KNOWN_LIMITATIONS.md`, `RELEASE_READINESS.md`, API/testing/development docs and ADR 0009.
- Tests: 139 Vitest, 73 Rust, 26 sidecar pytest, 41 licensing pytest and 23 Playwright tests passing locally.

### Security

- Account passwords and session tokens hashed at rest; session tokens stored in OS credential store for release desktop builds and stripped before renderer responses.
- Live Stripe keys refused unless `STRIPE_MODE=live` and `OJP_BILLING_ALLOW_LIVE=true`; no Stripe secret keys in desktop.
- Portal and invoice endpoints scoped to the authenticated account's own Stripe customer.

### Fixed after real Stripe test-mode verification

- Checkout sessions now set `customer_update.address=auto` and `customer_update.name=auto`, required by Stripe when automatic tax and tax-ID collection are enabled for an existing customer.
- Period-end cancellations are recognised from both `cancel_at_period_end` and Stripe's `cancel_at`/`canceled_at` representation; immediate cancellation sends a cancellation notice before the expiry notice, once per subscription.
- Container path handling no longer assumes a repository parent above `/app`; the Docker image copies the single-source `plans.json` and was smoke-tested with `/health` and `/api/plans`.

### Not done in this change

- No live Stripe resources, webhook endpoints, live portal configurations or charges were created. Live OJP Work product/price creation is deferred pending VAT/tax confirmation, production hostname and owner approval (`STRIPE_PRODUCTION_APPROVAL.md`).
- Production hosting/deployment at `https://licensing.ojpapps.com` is blocked: the hostname still serves the shared OJP IDE/OJP AI Platform service and no Render/Vercel credentials or new recurring-cost approval are available. Production SMTP delivery and production webhook registration remain unverified.

## [0.9.0] — 2026-12-23

### Added

- Tauri 2 + Rust desktop shell and React 19 + TypeScript + Vite + Tailwind front end with an OJP Work design system (`DESIGN.md`).
- Eight modes: Chat, Plan, Assisted, Autonomous, Read-only, Local-only, Coding agent and Research.
- Deterministic agent engine with persisted states, plans, budgets (steps, tool calls, tokens, minutes, retries, per-step iterations), approval workflow, checkpoints, sequential coordination, cancellation and emergency stop.
- Typed tool registry of 23 tools with risk categories, JSON schemas, feature keys, workspace boundaries, symlink/traversal protection, command classification, output limits and secret redaction.
- SQLite storage for settings, providers, conversations, messages, attachments, workspaces, tasks, events, approvals, executions, audit, artefacts, research, MCP servers, workflows, runs and licence state.
- Providers: Ollama, LM Studio, experimental OJP Model sidecar, deterministic mock provider, OpenAI, Anthropic, Gemini, DeepSeek, OpenRouter and custom endpoints. API key storage via macOS Keychain, Linux Secret Service and Windows DPAPI.
- Streaming chat with reasoning display, Markdown/GFM/KaTeX/highlight.js rendering, copy controls, attachments and stop generation.
- Document generation helper for docx, pdf, xlsx, pptx, md, txt, csv, json, html and tex; inspect/preview and delete.
- Research library with public URL validation, bounded fetch, local excerpts and citation export.
- MCP client for stdio and HTTP servers, tool discovery, testing, explicit per-call approval and untrusted-result handling.
- Persistent automations with templates, schedules, run history and manual runs.
- Subscription plans in `plans.json`: Community, Professional (£19.99/month or £199.99/year), Business (£39.99/month or £399.99/year), Enterprise (custom). Offline Ed25519 licence verification with 14-day grace, plan gating and test helpers.
- FastAPI licensing service with Stripe test-mode client, checkout, billing portal, entitlement refresh, webhook HMAC verification, replay protection and simulated development flow.
- Rust commands for checkout and billing portal with URL validation, simulated session completion and secret redaction.
- Browser demo backend with honest simulation labels, used for Playwright and interface demonstrations.
- Automated tests: 134 Vitest tests, 67 Rust tests, 26 sidecar pytest tests, 22 licensing pytest tests and 21 Playwright tests.
- Packaging and checksum scripts, release documentation, threat model, architecture decision records, landing page and launch materials.

### Security

- Ed25519 tokens with audience and device claims; development tokens restricted to debug builds with test mode.
- Stripe live keys rejected in test mode; no Stripe secret keys in desktop code or repository.
- Provider keys never stored in SQLite or logs; masked hints only.
- Local-only mode blocks non-loopback provider, research and MCP requests.
- Raw HTML is not rendered from model output; strict CSP; minimal Tauri capabilities.

### Known limitations

See `KNOWN_LIMITATIONS.md` and `RELEASE_READINESS.md`. Live Stripe billing, Apple signing/notarisation, release repository publication and full OJP Model RC3 inference validation remain open.
