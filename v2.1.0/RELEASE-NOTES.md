# OJP Work 2.1.0 — Team Collaboration, Workflow Automation and Backend Foundation

**Product:** OJP Work (singular)  
**Company:** OJP Applications Ltd  
**Positioning:** Your AI Workforce. Anywhere.  
**Release date:** 25 December 2026  
**Desktop version:** 2.1.0  
**Licensing service:** 1.5.0

## Highlights

- **Parallel Team mode:** Team plans are validated dependency graphs. Independent specialist branches run as concurrent child tasks with partitioned shared token/tool/time budgets, cancellation propagation and a reviewer consolidation step.
- **Structured workflow automation:** v2 workflow definitions support multi-step agent tasks, conditions, approval checkpoints and parallel `dependsOn` branches. Added workflow versions/restore, duplicate, JSON import/export, run cancellation, approval cards in the UI, advanced JSON editing, signed webhook/event trigger injection with HMAC-SHA256 and replay protection, and new commercial templates (customer enquiry management, email classification/drafting, parallel business review).
- **Organisation and RBAC backend:** Licensing service APIs for organisations, six roles, granular permissions, invitations, ownership transfer, resource grants, audit/export and usage summary with cross-tenant isolation tests.
- **Durable server-task foundation:** Licensing service store/worker and `/api/server-tasks` APIs provide a durable queue, states, leases/heartbeats, retry/backoff, dead-lettering, cancellation, approvals, idempotency, quotas, token budgets and encrypted per-task provider credentials. Disabled by default (`OJP_SERVER_TASKS_ENABLED=false`); model-only, no server-side tool loop; awaiting production provider credentials and capacity verification.
- **OAuth connector and marketplace backend foundations:** Test-verified backend modules for encrypted OAuth connector lifecycle and third-party marketplace manifest/developer/moderation/install/rating/reporting/sandbox ledger infrastructure; both remain disabled by default pending provider credentials, approvals, developer terms and commercial arrangements.
- **AI workforce templates:** Added customer enquiry, email classification/drafting and parallel business review templates alongside the existing Credit Controller, Business Manager, Financial Analyst, Document Specialist and other official roles.

## Preserved compatibility

- Official OJP Work name, logo, identifiers (`uk.co.ojpapplications.ojpwork`; desktop `com.ojpapps.ojpwork`), deep links, API namespaces, store records and existing subscription product IDs/prices are unchanged.
- Desktop version bumped to 2.1.0; licensing plans metadata bumped to 2.1.0 with feature keys and prices unchanged; licensing service reports 1.5.0.
- Database migration v4 adds task parent linkage for Team child tasks; migration v5 adds workflow versions, run steps, trigger events and run state/cancel columns. Both are additive/backward compatible.
- Android 2.0.0 (2) was approved and is publicly available on Google Play (178 countries/regions; listing version 2.0.0 updated 25 December 2026). The iOS 1.0.0 review submission was withdrawn and replaced by iOS 2.0.0 build 2, uploaded/processed and submitted for App Review at 2026-12-25T16:55:40Z (WAITING_FOR_REVIEW; not yet public). Mobile source remains 2.0.0.

## Explicit limitations / deferred scope

- **Windows x64 2.1.0:** cross-compiled with `cargo-xwin` from tested Rust source, unsigned founder-approved; native Windows Defender/tests/install/launch smoke were **not** run because no native Windows environment is available and GitHub Actions remains billing-blocked.
- **Server-side execution:** not activated in production; no closed-app autonomous tool execution, hosted model credits or server tool loop; clients do not yet surface server tasks; requires configured provider credentials, capacity/cost review and deployment verification.
- **Organisations:** backend API only; desktop/mobile organisation management UI, shared workspace/project sync and seat billing are not implemented.
- **OAuth connectors:** framework only and disabled; no provider credentials/consent screens/verification; no live Gmail/Calendar/Drive/GitHub/Microsoft/Slack/Xero/QuickBooks/Stripe/Open Banking connectors.
- **Marketplace:** third-party publication/install execution/payouts remain disabled; no live commissions or developer onboarding; first-party catalogue unchanged.
- **Workflows:** structured steps are edited as JSON (no drag-and-drop builder); no live inbound HTTP webhook listener, document watcher, or automatic email/connector event listeners. Webhook/event triggers are delivered through the authorised signed trigger command; condition/approval/agent steps execute locally.
- **Mobile:** remote/background task execution and push notifications are not implemented; Android 2.0.0 is public on Google Play (178 countries/regions); iOS 2.0.0 build 2 is submitted for App Review and not yet public.
- **Transactional email:** authenticated `hello@ojpapps.com` sender remains blocked on a Workspace credential; current sender remains `ojp.applications@gmail.com` with Reply-To `hello@ojpapps.com`.
- **Payments:** no live charge was created; founder waiver remains; sandbox/licensing tests passed.
- **Legal:** policies are founder-approved and updated for 2.1.0 data handling, not independent legal advice; marketplace/connector terms and DPA/regulatory review remain outstanding before activation.

See `KNOWN_LIMITATIONS.md`, `docs/OJP_WORK_2.1_IMPLEMENTATION_TRACKER.md` and `RELEASE_READINESS.md`.
