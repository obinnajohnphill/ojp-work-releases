## [2.4.1] — Windows installer correction and capability registry (26 December 2026)

### Fixed

- **Windows 2.4.0 setup defect:** native Windows validation showed the 2.4.0 setup asset installed a stale 0.11.0 executable/registry metadata because staging selected the first NSIS file from a cache containing older installers. 2.4.1 selects the exact versioned installer and ships PE 2.4.1 binaries; 2.4.0 remains immutable for audit and 2.4.1 supersedes it.
- **Capability-role safety:** `vision`, `embedding` and `reranker` roles no longer fall back to a text-only chat model when the capability model is missing; requests fail safely with OJP-only guidance.
- **Capability registry 2026.12.26.2:** embeds OJP Vision 0.1.0 (verified macOS arm64), optional OJP Reranker 0.1.0 (hybrid remains default), experimental OJP Mobile 0.6B/1.7B distributions and Linux x86_64 native 30B IQ2_M CPU evidence.

### Verification

- 154 Rust lib tests (including updated router test) and 176 Vitest/typecheck pass; macOS arm64/Universal signed, notarised/stapled and smoke-tested; 2.3.0 → 2.4.1 upgrade preserves workspace/settings and migrates to OJP Auto schema 8; Linux x86_64/ARM64 signed and smoke-tested; Windows native validation recorded in release evidence.
- Mobile 2.4.0 remains published on Google Play (Android) and `WAITING_FOR_REVIEW` on iOS build 5; mobile safe-routing source fix is included for the next mobile build while 2.4.0 does not invoke vision kind.

# Changelog

## [2.4.0] — OJP Sovereign AI Ecosystem (26 December 2026; desktop release published)

### Added

- **OJP Auto default:** default provider is `ojp-auto` / model `auto`; `agent::resolve_model` verifies the embedded/cached signed OJP registry, discovers installed OJP Model-family Ollama models, enforces capability/hardware eligibility, routes by task classification and records routing provenance on tasks, events and messages. External providers are never selected by OJP Auto or used as fallback.
- **Signed ecosystem registry:** `src-tauri/resources/ojp-model-registry.json` + `.sig` (registry `2026.12.26.1`, schema 1.0, Ed25519 verified against the pinned OJP update key); `verify_ojp_release`-independent `ojp_registry` module validates schema, OJP-family policy, provenance/disclosure and version; `refresh_model_registry` fetches a newer signed registry from `https://ojpapps.com/ojp-model/registry.json` with signature verification, rollback protection and audit logging.
- **Explicit external-provider consent:** schema migration v8 adds `inference_policy`, `external_providers_enabled` and `external_provider_consent`; legacy defaults/blank/`qwen3:8b` migrate to OJP Auto while explicit external selections and credentials are preserved; external provider enablement, testing and discovery remain blocked unless explicitly enabled, consented and policy allows external providers.
- **UI:** Models and Settings show OJP Auto, OJP-only/allow-external policy, explicit external-provider consent, verified OJP provisioning provenance, and an OJP registry refresh action; external providers remain disabled by default.

### Measured evidence (local, 26 December 2026)

- `ojp_model_bench.py` on macOS arm64 / 18 GiB: OJP AI Model 0.8.0 (Qwen3 8B Q4_K_M) ~23–30 tok/s, warm task latency ~1.3–2.8 s; OJP Model v0.3.2-rc1 (30B IQ2_M) ~9.1–9.7 tok/s, task latency ~11–19 s; both passed general, instruction, arithmetic reasoning, coding syntax, structured JSON and tool-call tasks.
- Live smoke: `live_ojp_auto_routes_local_simple_task_to_ojp_model` routed `ojp-auto::auto` to `ojp-ai-model:0.8.0` in 16–28 ms; autonomous task Completed in 12.4 s.

### Explicit gaps

- No verified OJP vision model and no dedicated OJP reranker weights exist; vision requests fail safely and no external provider is substituted.
- No OJP-managed remote inference service is deployed; OJP Model 30B remains experimental and text-only.
- **Published desktop release:** OJP Work 2.4.0 is public at https://github.com/obinnajohnphill/ojp-work-releases/releases/tag/v2.4.0 (51 assets, 14 verified artefacts; macOS arm64 + Universal Developer ID signed/notarised/stapled; Linux x86_64 + ARM64 OpenPGP signed and smoke-tested; Windows x64 unsigned founder-approved cross-compiled with cargo-xwin, native Windows verification still unavailable). Desktop build source commit `b5f9160`; signed update manifest published and website update feed 2.4.0. Mobile source/commit `1ac3e41`: Android 2.4.0 (versionCode 4) is published on Google Play (public Play Store listing reports 2.4.0 with the 2.4.0 release notes; production track release status completed); iOS 2.4.0 build 5 `VALID` uploaded, superseded review withdrawn and submitted `WAITING_FOR_REVIEW` (not public until Apple approves/releases).

## [2.3.0] — Execution reliability and performance (26 December 2026)

### Fixed

- **Final responses not shown live:** task completion now writes the deterministic closure message (`task-final-<task id>-a<attempt>`) atomically with terminal status/outcome/events, emits `message://created` with the full message object, and the open conversation upserts it and reconciles persisted messages on events and a periodic Tauri timer. Duplicate closure events are prevented; retry preserves prior messages.
- **Python 3.9 document helper crash:** removed the backslash inside an f-string expression in `sidecar/document_tool.py`; added regression test executing `/usr/bin/python3` across PDF/Markdown/TXT/HTML/CSV/JSON/TeX.
- **Protocol-error loops and slow tasks:** tolerant parser for common local-model action variants (direct tool-name actions, nested `tool_calls`/`function_call`, flat arguments, final/report aliases), rejects tool-markup plain text, captures redacted raw reply previews, stops after 2 consecutive invalid replies, detects repeated identical tool calls (default 3), and enforces per-call/task deadlines plus tool timeout.
- **False completion after failed tools:** runs where every tool call failed become `Partially completed` with verification error/limitations; outcome records operations/deliverables verified against the database and filesystem.
- **Stuck running tasks / no recovery:** migration v7 adds heartbeat/lease/phase/error/outcome/complexity/attempt columns; heartbeats renew during long model calls; watchdog recovers stale workers to `Interrupted` with deterministic closure; startup recovery marks active tasks `Interrupted` (history preserved) and closes pending approvals.
- **Slow cancellation:** provider HTTP sends/streams select on cancellation; `complete_chat` aborts its stream on drop/timeout; `cancel_task` immediately finalises `Cancelled` atomically and propagates to Team children.
- **Structured errors and recovery controls:** structured error JSON (id, task id, step, category, sanitised details, explanation, retryable, timestamp, correlation id) persisted/emitted; new Retry command/UI restarts failed/timed-out/cancelled/partially-completed/interrupted tasks with fresh state and preserved history; Resume accepts Paused/Interrupted.
- **Lifecycle state machine:** explicit 19-state persisted lifecycle with validated transitions, timestamps, phase, step/retry/error/outcome/deliverable persistence, legacy status normalisation (`AwaitingApproval`→`Waiting for approval`, `Blocked`→`Failed`) and optional concurrency queue using `Queued`.
- **UI progress/outcome:** phase-aware real progress labels (no invented percentages), Outcome block with completed timestamp/duration/operations/deliverables/limitations/next actions, heartbeat display, structured error explanation, Retry/Resume controls, new status badges/event views; browser demo mock parity updated.

### Added

- **Complexity-aware routing:** simple objectives skip the planning model call and use tighter bounds (≤2 steps, ≤10 tool calls, ≤6 iterations, ≤15 min, ≤120k tokens); moderate ≤6 steps/25 calls/8 iterations/30 min/250k; complex uses configured limits. Context history is bounded by `context_tokens`. Unsuitable/embedding models are rejected with an explanation and never silently switched.
- **Deterministic outcomes:** every terminal state has a report with standard Outcome section (status, completed timestamp, duration, steps, operations, verified deliverables, limitations, next actions) and `outcome_json`.
- **Benchmarks and stress suite:** 12 executable scenarios (`work_benchmark.rs`) with baseline/after JSON under `benchmarks/` and 72-run failure-injection/stress suite (`engine_stress.rs`); `docs/OJP_WORK_2.3_EXECUTION_ENGINE_REPORT.md` records root causes, measured results, lifecycle/functionality matrices, security/testing, per-platform release evidence and remaining limitations.
- **Documentation/QA:** `docs/OJP_WORK_2.3.0_RELEASE_NOTES.md`, `docs/OJP_WORK_2.3_QA_REPORT.md`, `docs/OJP_WORK_2.3_IMPLEMENTATION_TRACKER.md`, updated README/CHANGELOG/KNOWN_LIMITATIONS/DEVELOPMENT_STATUS/CROSS_PLATFORM_BUILD/RELEASE_READINESS.

### Changed

- Desktop version bumped to 2.3.0; schema version 7; licensing service remains 1.5.0; iOS version metadata updated to 2.3.0 build 4 and replaced in App Store review; Android remains 2.1.0 (versionCode 3); product IDs, prices, plan feature keys, accounts, workspaces, conversation histories and legal terms unchanged.
- Rust tests **145** unit + integration stress (72 runs) + benchmark (108 runs); frontend **176 Vitest**, Playwright **27**, Python **255**.
- Mobile store state inspected 26 December 2026: Google Play reports Android 2.1.0 (3) `PUBLISHED`; App Store Connect pending iOS 2.1.0 build 3 submission `c650294d-c83e-4076-a22e-c400d8469c85` was withdrawn and replaced by iOS 2.3.0 build 4 (`f0a909e2-e251-4da6-9e72-576fec3ffdaa`, IPA SHA-256 `5ebcb74b1b909ea6b84f8dad23764cec17fb1d33f5fbba89831e760836aa09ba`) submitted at `2026-12-26T12:42:27.575Z` in submission `219d1b39-4a60-40a5-8d0e-4e4225cb7f53` (`WAITING_FOR_REVIEW`; not public until Apple approves/releases).

## [2.2.1] — Agent workspace/tool hotfix (25 December 2026)

### Fixed

- **Autonomous/agent tasks lost all workspace tools after opening legacy conversations:** opening a conversation with no workspace (or an archived workspace) cleared `activeWorkspaceId`/`active_workspace_id`; subsequent tasks were stored with `workspace_id = NULL`, so `allowed_tool_definitions` filtered out every file/shell tool (leaving only web/document tools) and the agent reported it had no shell or directory-listing tool. Conversations without a workspace now fall back to the active/default workspace, `sendMessage` re-resolves and persists the default workspace, and backend task creation (`record_task`), task execution/resume (`run_task_inner`) and task command creation attach the active/default workspace automatically.
- **Legacy conversation binding:** creating a task in a workspace-less conversation binds that conversation to the task workspace so reopening it restores context.
- **Root-directory tool arguments:** `list_directory`, `search_files` and `search_file_contents` now correctly treat `.`/empty path as the workspace root instead of failing with "Path must not be empty".
- **Orphaned tasks from crashes:** startup recovery now moves tasks left in `Created` (older crash path before background start) to `Paused` with a clear explanation so they can be resumed instead of remaining stuck forever.

### Changed

- Desktop/plans metadata version bumped to 2.2.1; no price, product ID, account, subscription or legal changes; mobile source remains 2.1.0.
- Regression tests added: end-to-end autonomous task with default workspace exposes `run_command`/`list_directory` and lists workspace files; old task repaired when run; legacy conversation binds workspace; frontend fallback for legacy conversation and stale active workspace.

## [2.2.0] — Stability, workspaces and conversation continuity (25 December 2026)

### Fixed

- **Automated-service crash:** synchronous Tauri task/workflow commands called `tokio::spawn` outside a Tokio runtime context, panicking with `there is no reactor running` and aborting release builds (`panic = "abort"`). Added `spawn_detached` (current runtime or Tauri async runtime fallback), switched release profile to `panic = "unwind"`, added panic containment for task/workflow/chat background work with visible failed states, and added regression tests reproducing the original panic. Removed a remaining workflow `expect` panic path.
- **Conversation history and continuation:** clicking conversations restores workspace, model, mode, project, employee, linked task, messages, attachments and deliverables with loading/error/retry states; follow-up messages continue the same conversation with bounded prior history (chat and agent); old conversations in archived workspaces no longer reactivate the archived workspace.

### Added

- **Workspace management:** full create/edit/validate/default/archive/restore/remove/open-folder/recovery UI and Rust commands; description, instructions and default model; path validation for relative/root/file/unwritable/duplicate folders; Unicode/space path support; archive/remove never delete files; database migration v6; documents saved into workspace `artifacts/` metadata.
- **Automatic default workspace provisioning:** creates `Documents/OJP Work/Workspaces/Personal` (or app-data fallback) idempotently on first boot/empty list, and after removing the last workspace; existing workspaces are preserved.
- **Conversation archive/export and filters:** sidebar search/rename/pin/workspace filter/archive/restore/delete; local Markdown conversation export (`0600` on Unix) with tests.
- **Local diagnostics:** sanitised panic hook, bounded app/panic logs, Settings-triggered JSON diagnostic export under `exports/` excluding conversation content/credentials and redacting secrets; tests for redaction and exclusions.
- **Mobile 2.1.0 workspace parity:** native iOS (build 3) and Android (versionCode 3 / 2.1.0) local workspace management in app-private storage, default provisioning, legacy data migration, workspace-scoped data and instructions in prompts; version metadata and tests updated.

### Changed

- Desktop/plans metadata version bumped to 2.2.0 with existing feature keys and prices unchanged; licensing service remains 1.5.0; mobile source bumped to 2.1.0 (iOS build 3, Android versionCode 3).
- Documents generated from desktop write into the active workspace `artifacts/` folder with workspace metadata; archived/unavailable/non-writable workspaces are rejected for new tasks/conversations/documents.
- Documentation, legal privacy notice (workspace/default folder/local diagnostics accuracy; hashes updated), QA report and 2.2.0 implementation tracker updated.

### Limitations retained/disclosed

- Windows x64 2.2.0 remains cross-compiled with `cargo-xwin`, unsigned founder-approved, with native Windows Defender/tests/smoke not re-run and disclosed.
- Android 2.1.0 (3) uploaded to Google Play production awaiting review (public verified listing remains 2.0.0 (2)); iOS 2.1.0 build 3 submitted for App Review (`WAITING_FOR_REVIEW`, not public) after inspecting and withdrawing the pending 2.0.0 build 2 submission.
- Server-side tasks remain disabled in production; organisation sync UI, OAuth connectors, third-party marketplace, mobile background execution and push remain unimplemented/disabled; `hello@ojpapps.com` Workspace sender credential and independent legal review remain external blockers; live payment smoke waiver remains in force.

## [2.1.0] — Team collaboration, structured workflow automation, organisations and server-task foundation (25 December 2026)

### Added

- **Genuine parallel Team execution:** Team mode now builds a validated dependency DAG. Independent specialist branches run concurrently as child tasks through the existing deterministic agent engine, with a reviewer step consolidating all branches. Includes per-branch plans, shared parent token/tool/time budget partitioning, configurable `team_max_parallel` (default 4), cancellation propagation to running child tasks, branch failure handling and accessible child-task history. Verified with a real local concurrency test showing overlapping provider requests.
- **Structured v2 workflow engine:** Workflow definitions now accept `schemaVersion: 2` with `agent`, `condition` and `approval` steps, `dependsOn` dependency branches executed in parallel, safe `when` guards (contains/not_contains/equals/not_equals/truthy/exists/always/never), editable structured definitions in the Automations UI, workflow approval cards, run cancellation, prompt-preserving structured workflow edits, version snapshots, version restore, duplicate, JSON import/export and new functional templates (customer enquiry management, email classification/drafting, parallel business review). Added signed webhook/event trigger injection with HMAC-SHA256, timestamp tolerance, per-workflow dedupe/replay protection and OS credential-store secret storage. Database migration v5 adds workflow version/run-step/trigger-event tables and run state/cancel fields.
- **Organisations, memberships and RBAC backend:** New `services/licensing/organisations.py` and authenticated `/api/organisations...` routes covering organisations, six roles (owner, admin, workspace_manager, member, reviewer, read_only), granular permission matrix, single-use expiring email invitations, ownership transfer, role/member management, soft deletion, resource grants, audit, export and usage summary. Cross-tenant isolation and permission tests included (29 unit tests + HTTP integration tests).
- **Durable server-side task foundation:** New `services/licensing/server_tasks.py` and authenticated `/api/server-tasks` routes with SQLite durable queue/worker, task states, leases/heartbeats, exponential retry/backoff, dead-lettering, cancellation, pause/resume, approval checkpoint flow, idempotency, per-account/org active quotas, token budgets, encrypted per-task provider credentials, audit events and local OpenAI-compatible provider integration. **Disabled by default** (`OJP_SERVER_TASKS_ENABLED=false`); model-only (no server tool loop) and awaiting provider credentials/production capacity verification (36 unit tests + HTTP worker integration test).
- **OAuth connector framework and marketplace developer backend foundations:** Added self-contained backend modules and test suites for OAuth connector lifecycle (PKCE, encrypted token vault, scope allow-list, refresh/revocation, health and rate limiting; connectors disabled without provider credentials) and third-party marketplace developer/manifest/moderation/install/rating/reporting/sandbox ledger infrastructure (public marketplace disabled by default, no live payouts).
- **Backend service 1.5.0:** Organisation and server-task APIs added alongside existing licensing/mobile billing; `plans.json` metadata bumped to 2.1.0 without changing product IDs, feature keys, prices or customer entitlements.

### Changed

- Desktop/web/mobile-facing version metadata: desktop `2.1.0`; licensing service `1.5.0`; browser demo update check 2.1.0.
- Workflow UI now warns/provides JSON editor for structured workflows, shows structured step counts, surfaces workflow approval checkpoints, allows cancelling active runs, and preserves structured definitions when toggling enablement.
- Documentation updated with 2.1.0 feature behaviour, security controls, explicit limitations and implementation tracker evidence.

### Limitations retained/disclosed

- Native Windows 2.1.0 verification remains unavailable (no Windows VM/runner; Actions billing-blocked); Windows package remains cross-compiled with cargo-xwin and unsigned founder-approved.
- Server-side tasks are not activated in production; no closed-app tool execution, no server tool loop/provider credentials; clients do not yet surface remote tasks.
- Organisations/RBAC backend is implemented/tested but desktop/mobile organisation UI, shared workspace sync and seat billing are not implemented.
- OAuth connectors are framework-only/disabled without provider credentials/consent; no live Gmail/Calendar/Drive/GitHub/Microsoft/Slack/Xero/QuickBooks/Stripe/Open Banking connections.
- Marketplace third-party publishing/install execution/payouts remain disabled; first-party catalogue unchanged.
- Structured workflows have no visual drag-and-drop builder and no live network webhook listener, document watcher or automatic email/connector event listener; triggers require authorised event injection.
- Mobile source stays 2.0.0 for the pending store releases; mobile remote/background execution and push notifications remain unimplemented.
- Transactional email `hello@ojpapps.com` authenticated sender remains blocked on Workspace credential; live payment smoke waiver remains in force; legal policies founder-approved not independent legal advice.

## [2.0.0] — OJP Work AI Workforce release (25 December 2026)

### Added

- **First-party AI employee catalogue (10 official roles):** Personal Assistant, Research Analyst, Business Manager, Credit Controller, Financial Analyst, Marketing Manager, Sales Assistant, Recruitment Assistant, Software Engineer and Document Specialist. Each profile has explicit instructions, an allow-listed tool set, plan feature gate, execution budget defaults and approval policy; built-ins are read-only and seeded idempotently in SQLite migration v3.
- **Custom AI employees with version history:** create, edit and delete local custom profiles with validated tool names, optional plan feature gate, configurable execution limits, strict or standard approvals, output format and enabled state. Every save writes a version snapshot; built-ins cannot be edited/deleted or grant themselves tools.
- **Work and Team execution modes:** Work mode runs a bounded multi-step objective with a selected AI employee and explicit approvals for consequential actions; Team mode enforces at least two specialist roles in the shared deterministic multi-agent plan and consolidates the result. Tool allow-lists, plan features and strict approval policies are enforced in Rust, independently of model output.
- **Persistent projects:** local projects with description, reusable instructions and optional workspace association; conversations and tasks carry project context into prompts and project deletion clears links without deleting history.
- **Local usage ledger and optional token budget:** records task runs, individual tool calls and chat messages with model/provider, tokens, duration, employee and project attribution; new Home/Usage surfaces show monthly and daily totals by employee and model. `monthly_token_budget` defaults to 0 (no cap) so existing customers are not silently restricted; when configured, Rust blocks new chat/agent work at the limit.
- **Workforce UI:** new Home dashboard, Work view with employee/project selectors, AI Employees catalogue/detail/editor, Projects, Scheduled Tasks, Marketplace (first-party official catalogue only; third-party publishing feature flag disabled), updated Workflows view with employee/project selection and eight commercial templates (weekly business performance, outstanding invoice monitoring, monthly expense analysis, document processing, competitor research, job opportunities, marketing content, software repository review), and new plan/positioning copy.
- **Native mobile AI employees (next release source 2.0.0):** both iOS and Android add the official AI employee catalogue, plan checks and a real one-shot completion path through the user's configured provider, plus the new positioning copy. Existing identifiers and four store subscription products are preserved. Audit baseline remains Android 1.0.0 live/public and iOS 1.0.0 waiting for App Store review; next mobile builds must not be claimed available until store approval/publication is verified.
- **Backend metadata sync:** OJP Work licensing service bumped to `1.4.0` (`/health`) and `plans.json` updated with 2.0 positioning and plan feature descriptions; feature keys and prices are unchanged for backward compatibility. Existing Stripe/App Store/Google Play entitlements remain compatible.

### Changed

- Database schema migration v3 adds `projects`, `ai_employees`, `ai_employee_versions` and `usage_events` tables plus nullable project/employee associations on conversations/tasks/artifacts; migration remains backward-compatible with existing data.
- Agent system/step prompts include selected employee profile, project instructions as untrusted configured data, Work/Team guidance and strict output expectations; project and employee instructions cannot override security rules or deterministic policy.
- Desktop product version bumped to `2.0.0` across package/Cargo/Tauri/plans metadata; browser demo backend mirrors workforce, projects, usage and workflow changes.
- Workflow schedule validation adds `monthly` (30-day interval) in addition to manual/hourly/daily/weekly/custom intervals; scheduler continues to guard overlapping runs and runs only while the desktop app is open.

### Security and limitations

- Employee allow-lists are enforced before tool execution in Rust; a denied request is recorded as a `policy_denied` event and returned to the model without execution. Approvals remain mandatory for sensitive/destructive/network/terminal actions and strict employees escalate otherwise-allowed consequential calls.
- Not implemented in this release and not advertised: server-side durable task execution when clients are closed, third-party agent marketplace publishing/ratings/commissions, OAuth connector suite beyond the existing MCP client, multi-user organisation workspaces/RBAC, visually branched webhook/email/document-trigger workflow builder, and mobile tool/background execution. See `KNOWN_LIMITATIONS.md`.

### Release verification and publication

- Verified 25 December 2026 UTC: `cargo test` 97 passed; `pnpm typecheck`, `pnpm lint`, `pnpm test` 150 passed (19 files), `pnpm build`; Playwright e2e 24 passed; Python licensing 81 + sidecar 26 passed; mobile Android JVM tests/lint/release AAB and iOS simulator tests (5) passed; website `npm test` 111 passed.
- Desktop release `v2.0.0` published in `ojp-work-releases` from main commit `e757f00` with 51 assets and 14 verified artefacts (macOS arm64 + Universal notarised/stapled/smoke-tested; Linux x86_64/ARM64 OpenPGP-signed/smoke-tested; Windows x64 cross-compiled with `cargo-xwin`, unsigned founder-approved, SHA-256 verified, native Windows Defender/tests/smoke not re-run and disclosed). Signed 5-platform update manifest, combined checksums, Linux OpenPGP manifest/signatures and SPDX SBOM verified; all 22 live release asset/metadata URLs returned HTTP 200 with matching sizes.
- Published website live from `master` commit `9271685` (GitHub Production deployment `8845340082`, success) with 2.0.0 download matrix, screenshots, pricing-safe copy and signed update feed (`stable.json` SHA-256 `4c002d41d966729fb9a6fdd7b5bde90cdbf2319470b89505212a4e64d14406dd`, `.sig` `4a2931467b9b3eafbf74bda7289fc444b9304844cfed6ff7d61445c8205383ee`). Previous `v0.11.0` release remains available.
- Mobile store stage: Android signed AAB SHA-256 `4dfe5a7f4e0d584a2ed4cf54f3fc56982c950c621842ce7e47c721d61175f959` uploaded/submitted; Play Console shows `2.0.0 (2)` in review while public listing remains `1.0.0`. iOS 1.0.0 remains `WAITING_FOR_REVIEW` (untouched); signed iOS 2.0.0 IPA built locally (SHA-256 `ba4d50ddd6daf9ea2f658746da6c80eaee25d099a785cadbbf8e67cbee6fb553`) but not uploaded/submitted.
- Licensing service version `1.4.0` live at `https://work-licensing.ojpapps.com` (metadata-only sync; 27 markets; existing product IDs, feature keys and prices unchanged; 0 live charges).

## [0.11.0] — Expanded international availability, tax monitoring and operational remediation (25 December 2026 UTC; verification 24–25 December 2026)

### Added

- **Expanded tax-screened availability to 27 markets:** GB, US, CA, AU, NZ, CH, JP, ZA, SG, NO, HK, QA, BN, TW, TH, MY, PH, AZ, UA, EG, ZM, BA, IS, BW, LK, GI and SC, each with a fixed local-currency price in `plans.json` and Stripe Price `currency_options` on the existing four live/test prices (no duplicate products/prices; GBP base prices unchanged). New currencies: QAR, BND, TWD, THB, MYR, PHP, AZN, UAH, EGP, ZMW, BAM, ISK, BWP, LKR, GIP and SCR. Existing subscriptions are not repriced.
- **Machine-readable jurisdiction and tax-monitoring matrix:** `services/licensing/tax_jurisdictions.json` records 27 enabled markets with currency, regime/rate, threshold, monitoring scope, B2B/B2C position, customer-location evidence, registration requirement, authoritative source URL and review date (next review 2027-03-31), plus 222 restricted jurisdictions in five documented reason groups. Checkout/webhook validation rejects unsupported/mismatched countries and currencies (403/400).
- **Jurisdiction revenue and threshold monitoring:** new `tax_monitor.py` and monitor integration aggregate billing country, currency and paid invoice receipts (`invoice_receipts`) plus active-subscription run-rate; alerts at 75% warning, 90% critical and 100% breach, secondary quarterly thresholds, Switzerland worldwide and Singapore global/local tests, unconfigured-jurisdiction revenue, config drift and overdue review dates. Schema migrations add `billing_country` to checkout/subscription rows and `invoice_receipts` table; API `/health` exposes `tax_supported_markets`, review dates, `email_auth_method` and `email_sender_matches_account`; service version bumped to **1.2.0**. Licensing tests 69 pass; deploy-repo tests 49 pass; Rust 89; Vitest 143; sidecar 26.
- **OAuth2/XOAUTH2 transactional SMTP support:** `SMTP_OAUTH_CLIENT_ID`, `SMTP_OAUTH_CLIENT_SECRET`, `SMTP_OAUTH_REFRESH_TOKEN` (plus optional token URL) implemented in the emailer with fail-closed incomplete-config handling and tests. Existing app-password transport remains compatible. Exact Workspace steps, verification script `services/licensing/scripts/send_test_email.py` and `services/licensing/EMAIL_SENDER.md` added. The authenticated `hello@ojpapps.com` sender remains blocked on a missing Workspace credential; actual sender remains `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`.
- **Legal adviser handover:** `legal/LEGAL_ADVISER_HANDOVER.md`; reviewed checklist and approved hashes refreshed for 0.11.0; consolidated legal package regenerated; policies/website updated for 27 markets/prices, local tax monitoring, data fields and accurate email disclosure (founder-approved revision; independent legal review still not obtained).
- **Local/native build and release work:** 0.11.0 packages for macOS arm64 and Universal (Developer ID signed, notarised/stapled, Gatekeeper accepted, smoke tested), Linux x86_64/ARM64 (native Ubuntu 24.04 containers, OpenPGP-signed/verified, enhanced smoke tested) and Windows x64 (built natively on a Windows runner; unsigned founder-approved, SHA-256 verified, Microsoft Defender scan clean, native Cargo 89/89 tests incl. DPAPI, sidecar 26 and licensing 69 tests, clean install/launch/SQLite bootstrap/uninstall smoke passed). Documented repeatable local/Docker/native fallback (`scripts/build_local_release.sh`, `scripts/linux_builder.Dockerfile`); assembled 14-artefact release with signed 5-platform update manifest, SPDX SBOM and signed Linux manifest; temporary CI transport repo workflows removed/secret deleted/private.

### Changed

- Billing country selector in the desktop app now exposes only the 27 supported markets instead of all 249 countries; plan cards and billing-currency badge show exact local-currency prices (including ISK whole-kronur display and JPY zero-decimal handling). `plans.json` version 0.11.0, pricing reference updated with rate sources/rounding.
- Docs updated for tax monitoring, 27-market matrix, exclusions, email OAuth/app-password support/blocker, monitoring/recovery, legal handover, local build fallback and release records.
- GitHub Actions billing block diagnosed exactly (recent account payments failed / spending limit; plus an unsupported `macos-14-arm64-us-xl` label in the legacy CI workflow). Founder waived GitHub Actions as a release requirement; no paid runners/minutes/spend; active workflows manually disabled across `ojp-work`, `ojp-model`, `ojp-licensing` and `ojp-model-releases`; local/Docker/native build fallback documented and used; temporary Windows transport repo cleaned (workflows removed, secret deleted, private).

### Fixed

- Corrected stale 0.10.0 documentation that claimed all countries were eligible; the released 0.10.0 allow-list was the 11 screened markets.
- Webhook processing records billing country and paid invoice receipts for tax monitoring and retains pseudonymous records through account deletion.

### Notes

- Live Stripe Price `currency_options` read-back verified exact 27-currency amounts; non-financial production catalogue, interval, webhook, portal and entitlement configuration verified. **0 live charges/subscriptions/invoices**; live payment smoke test remains permanently waived and no live payment requested. First genuine transaction remains monitored with documented rollback.
- OJP Model v0.3.1 cross-platform CLI release (macOS universal, Linux x86_64, Windows x86_64) published in `ojp-model-releases`; foundation weights remain unbundled and full 30B inference evidence remains macOS arm64 only as disclosed.
- **Publication:** release `v0.11.0` published in `ojp-work-releases` from commit `3c84675` at `2026-12-25T00:25:39Z` (51 assets, all 14 artifact URLs verified HTTP 200); website live from `master` content commit `f680f46` with final production deployment `dpl_AgqBEY3cpoD4YiKqqUAyWwHxzPFo`; signed feed served at `https://ojpapps.com/ojp-work/updates/stable.json` + `.sig`.

## [0.10.0] — International billing, data controls and 0.10.0 release (24 December 2026)

### Added

- **International multi-currency subscriptions:** paid self-serve subscriptions are available in 11 tax-screened markets — United Kingdom (GBP), United States (USD), Canada (CAD), Australia (AUD), New Zealand (NZD), Switzerland (CHF), Japan (JPY), South Africa (ZAR), Singapore (SGD), Norway (NOK) and Hong Kong (HKD) — using Stripe Price `currency_options` on the existing four live prices. No duplicate products or duplicate price objects were created. Local prices are fixed per market (rounded from ECB reference rates dated 24 December 2026 to `.99`, JPY to next ¥10); GBP base prices are unchanged (Professional £19.99/£199.99; Business £39.99/£399.99; Community free).
- **Checkout currency selection and validation:** new clients select billing country/region and display local plan prices in local currency; the backend validates country/currency pairing, passes Stripe Checkout `currency` and records subscription/checkout currency for entitlements, invoices and exports. Legacy 0.9.0 clients that omit `currency` derive the configured local currency from the validated billing country (or the GBP default for countries without a fixed local price). Stripe Checkout `adaptive_pricing={"enabled": true}` remains enabled but manual `currency_options` override conversion for the 11 configured local-currency markets; the session currency is explicitly set.
- **Self-service personal data export:** authenticated, password-confirmed `POST /api/account/export` returns account, subscription, checkout, invoice, entitlement-issuance, email-notification and account-audit records as JSON without password hashes, session/verification/reset/deletion tokens or Stripe secrets. Desktop app saves the export to a protected `exports/` JSON file under the application data directory (`0600` on Unix).
- **Secure self-service account deletion:** password + typed `DELETE` confirmation requests a single-use 30-minute email link (`GET /account/confirm-deletion` hosted page); final confirmation cancels active paid subscriptions in Stripe first, aborts without deleting if cancellation fails, anonymises/deletes account PII, sessions, tokens, email markers and issuance records, retains pseudonymous billing/audit records as disclosed, sends a final deletion confirmation email and revokes all access. Deleted accounts are rejected by login, sessions, checkout, portal and webhooks. Accidental-deletion guards: email verification, password, explicit `DELETE`, single-use expiring token and active-subscription cancellation.
- **International transactional emails and templates:** added deletion-request and account-deleted email templates.
- **Operational tooling:** Render monitor validates expected sales countries derived from `OJP_WORK_PROD_ENV_JSON` (11-market allow-list) and expected 11 billing currencies; staging/production env JSONs enforce the 11-market allow-list. Backend service version `1.1.0`.

### Changed

- **Pricing/tax disclosure:** `plans.json` now exposes `defaultCurrency`, `supportedCurrencies`, `currencies` metadata/prices and `pricingReference`; tax note no longer says prices are GBP-only. OJP Applications Ltd remains not UK VAT registered; no VAT is added and no VAT invoice/VAT number is generated. Fixed local-currency markets were selected after a digital-services tax threshold screen (thresholds/obligations documented in `TAX_CONFIGURATION.md`); checkout is restricted to the 11 supported markets; other jurisdictions (including EU/EEA, India, Nigeria, UAE, Brazil and Mexico) remain rejected pending tax/legal review and monitoring. Tax settings `automatic_tax=false`, `tax_id_collection=false` and billing address `required` are unchanged; existing subscriptions are not modified and no live price increase occurred.
- **Website, product page and legal policies:** updated to remove UK-only sales restrictions, show all countries/local-currency pricing, describe international tax treatment and self-service deletion/export; refreshed legal approval package effective for 0.10.0. (Tracked in the website repository and legal package.)
- **Desktop UI:** AccountView shows all billing countries/regions, local currency plan prices (GBP default outside fixed local-currency markets) and local-currency intervals, billing currency badge, data export and account deletion controls; invoice amounts handle zero-decimal currencies (JPY) correctly. Browser demo/backend, Tauri commands and Rust tests extended.

### Fixed

- JPY and other zero-decimal currency invoice amounts display without dividing by 100.
- Deleted accounts can no longer be updated by webhooks, looked up by email/customer, or used for login/checkout/portal/entitlements.
- Stripe checkout/subscription/checkout-session records now include currency for entitlements and invoices.

### Notes

- Live price `currency_options` and live non-financial Checkout verification (USD/JPY/CAD/GBP amounts; 0 charges/subscriptions/invoices) completed. No live payment smoke test performed; founder waiver remains in force and the first genuine transaction remains monitored.
- Transactional email sender fix to `hello@ojpapps.com` as authenticated Workspace sender remains blocked by the absence of `hello@ojpapps.com` SMTP/OAuth credentials; messages continue to authenticate as `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`. Details are recorded in `KNOWN_LIMITATIONS.md` and `services/licensing/OPERATIONS.md`.
- Release packages 0.10.0 for macOS, Windows and Linux refresh the 0.9.0 desktop apps.


## [0.9.0] — Public release (24 December 2026)

### Released

- **Public launch of OJP Work 0.9.0** by OJP Applications Ltd for macOS 11+ (Universal `x86_64`+`arm64` and Apple Silicon `arm64`), Windows 10/11 x64 (NSIS installer and portable ZIP) and Linux x86_64/ARM64 (AppImage, `.deb`, `.rpm`, `.tar.gz`).
- **Verified distribution:** 14 release artefacts published with combined `SHA256SUMS`, per-artefact SHA-256 checksums, OpenPGP-signed `SHA256SUMS-linux.txt` and detached `.asc` signatures, per-platform `BUILD-INFO`, SPDX-2.3 SBOM and a signed 5-platform update manifest.
- **Platform signing:** macOS Developer ID signed, Apple notarised/stapled and Gatekeeper accepted; Windows x64 unsigned under explicit founder-approved public distribution policy (SmartScreen warning documented; no Authenticode certificate claimed); Linux packages OpenPGP signed/verified with the existing OJP release key (`ECD3 9471 972E 02C9 7FA9 53C9 795F 4FCD 0284 0395`).
- **Public signed update feed activated:** `https://ojpapps.com/ojp-work/updates/stable.json` and `.sig`; desktop update checks remain user-initiated with Ed25519 manifest and SHA-256 verification and no silent installation.
- **Production live subscriptions enabled for eligible UK customers:** Community £0/£0; Professional £19.99/month or £199.99/year; Business £39.99/month or £399.99/year; Enterprise by enquiry. Prices in GBP; OJP Applications Ltd is not currently UK VAT registered, no VAT added, `tax_behavior=unspecified`, automatic tax/tax-ID collection disabled, sales restricted to GB. Managed in-app via Stripe Checkout and the Customer Portal.
- **Stripe verification before launch:** full Stripe test-mode lifecycle passed (Checkout £19.99/tax 0, webhooks, subscription lifecycle, portal, entitlement verification, cancellation/revocation, refund flows). Live restricted-key connectivity, active products/prices, dedicated Customer Portal configuration `bpc_1Uq1VsBgd75dgB1C9V72XkF9` and dedicated live webhook `we_1Uq9UJBgd75dgB1CbrrR9keV` at `https://work-licensing.ojpapps.com/webhooks/stripe` (11 events) were verified with non-financial operations. The founder waived the live payment smoke test on 24 December 2026 and accepted residual risk; **no live charge was made**; the first genuine transaction is monitored with alerting and rollback procedures.
- **Legal policies approved by the founder for publication effective 24 December 2026** (Terms of Service, EULA, Privacy Policy, Cancellation, Refund and Support Policy) at `https://ojpapps.com/ojp-work/terms`, `/eula`, `/privacy` and `/refunds`; founder approval is not independent professional legal review and unresolved items remain disclosed for legal advisers.
- **Website:** OJP Work public release, downloads, pricing (UK-only paid subscriptions), release notes, system requirements, screenshots and approved legal pages deployed to `https://ojpapps.com/`; homepage, products catalogue, navigation/footer and structured metadata updated; verified production versions refreshed for all 12 commercial products plus the OJP Model experimental pre-release (BizPilot 1.1.1, Nzuko 1.0.7, PDFPilot App Store link on the UK storefront).
- **Operations:** monitoring/alerting and encrypted off-host backups remain active; Render owner failure notifications enabled; first customer transaction monitoring and rollback procedures documented.

### Superseded planning notes

Earlier entries below dated 24 December 2026 describe the release candidate and preparation stages. Statements in those historical entries that policies were drafts, that live billing was guarded, or that public launch approval was outstanding were superseded by this public release. Distribution repository `ojp-work-releases` is public; the OJP Work source repository remains private.

All notable changes are documented here. Versions follow semantic versioning; 0.9.x is a commercial release candidate.

## [Unreleased] — Stripe subscription integration (feature branch)

### Security remediation, operations hardening and rebuilt release candidate (24 December 2026)

- **Pillow advisory remediation:** removed `Pillow` (CVE-2026-137940 / GHSA-rr9w-vmjp-9cg9; no patched release), `python-pptx` and `reportlab` from `sidecar/requirements.txt`; replaced PDF and PowerPoint generation with a standard-library writer in `sidecar/document_tool.py` (validated with pypdf and external python-pptx) and removed the Pillow-based `scripts/make_branding.py`; runtime requirements pass `pip-audit --strict` clean; rebuilt desktop binaries verified to contain no old imports.
- **Licensing service and proxy hardening:** added request-body size limits (proxy 2 MB, JSON 64 KB, admin 16 KB, webhook 1 MB), Content-Length/chunked validation, proxy socket timeouts, trusted edge client-IP derivation, secret stripping from the shared child process, HTTPS enforcement for mutations (safe GET/HEAD left to edge redirect), additional security headers/Cache-Control, account-scoped login failure lockout (10 failures/15 min), admin per-IP rate limiting and optional IP allowlist (`OJP_LICENSING_ADMIN_IPS`), no per-IP rate limiting on Stripe webhooks, and server-side absolute deadline fail-safe `OJP_BILLING_LIVE_UNTIL` for live checkout. Added `scripts/live_guard.py` for approved smoke windows. 51 licensing tests and 47 ojp-licensing tests pass.
- **Monitoring and alerting:** added `monitor.py` to the existing OJP Licensing Render container to check local/public health, production configuration invariants, SQLite connectivity, disk/memory, worker processes, TLS expiry and worker logs (webhook/email/auth/5xx/exception), sending deduplicated alerts through the existing Google SMTP account to the Render workspace owner and `hello@ojpapps.com`. Render failure email notifications verified enabled; test alert delivered/archived.
- **Encrypted off-host backups:** `monitor.py` creates daily online SQLite backups of production/staging, checks integrity, encrypts with AES-256-GCM (`OJPWBK1`) using a separately held custodian/Render key, decrypts and verifies integrity, retains 30 copies under `/data/backups`, and emails encrypted files + manifest to `hello@ojpapps.com`. Added `services/licensing/scripts/backup_restore.py` verify/restore tooling; first production/staging backups were emailed, retrieved via IMAP, decrypted and integrity-verified without exposing customer rows.
- **Transactional email accuracy:** added `Reply-To: hello@ojpapps.com`; documented that messages authenticate/display as the existing OJP Applications Google account `ojp.applications@gmail.com` (Gmail rewrites the `From` header), with legal/docs updated to match and a `hello@ojpapps.com` send-as alias noted as a future improvement.
- **Protected CI signing:** created protected GitHub environments `linux-release-signing` and `commercial-release` (branch `main`, tag `v*`) with existing OJP release signing subkey/passphrase, update signing key and `OJP_RELEASES_TOKEN`; added environment bindings to CI/release workflows. Release workflow run `51635835088` exercised CI Linux signing and produced Linux x86_64/Windows x64/SBOM artefacts.
- **Rebuilt and reverified release candidate:** macOS arm64 and Universal rebuilt/signed/notarised/stapled/Gatekeeper-accepted/smoke-tested; Linux x86_64/ARM64 rebuilt/signed/smoke-tested; Windows x64 rebuilt/Defender-scanned/smoke-tested; 14-artefact/49-file assembly verified with signed 5-platform update manifest and clean secret scan; private draft `ojp-work-releases` refreshed (`016baff`, 51 assets); website feature branch updated with synced gated manifest/legal drafts (`46161de`, 110 tests) but not deployed. Legal package remains **DRAFT — NOT APPROVED** with reconciliation notes, material differences from OJP IDE/OJP AI Platform policies and unresolved legal concerns. No live charge or public visibility change made.

### Changed — launch preparation and founder decisions (24 December 2026)

- **Shared production Stripe key reuse approved:** founder explicitly approved reusing the existing `OJP Licensing – Production` restricted live key for the OJP Work production backend (shared-credential/account-wide write risk accepted with isolation controls; no new key created, rotated or modified; key never in Git/logs/reports/binaries).
- **Production backend cut over to live configuration with checkout guard:** `OJP_WORK_PROD_ENV_JSON` updated via Render API with the approved live key, live OJP Work product/price IDs, dedicated live portal configuration and dedicated live webhook signing secret (from `OJP_WORK_PROD_LIVE_STRIPE_WEBHOOK_SECRET`), `STRIPE_MODE=live`, `OJP_BILLING_ALLOW_LIVE=false`. Deploy `dep-dcmiuv942hec73eoqreg` (commit `2dcd32c03f`) live; production `/health` verified `stripe_mode=live`, `live_payments_enabled=false`, `checkout_available=false`, prices/portal/products configured, automatic tax/tax-ID collection disabled, `sales_countries=["GB"]`, email configured; shared `licensing.ojpapps.com` health up. Live readback confirms 0 customers/subscriptions/invoices, 0 OJP Work live Checkout Sessions, 11 pre-existing expired sessions untouched. No live charge exists.
- **macOS notarisation completed:** both arm64 and Universal apps/DMGs notarised with existing authorised App Store Connect API credentials (no new Apple credentials created), stapled and validated; `xcrun stapler validate` passes and `spctl` reports `accepted` / `source=Notarized Developer ID`; `codesign --verify --deep --strict` valid; `lipo` confirms arm64 and Universal `x86_64 arm64`. Fresh notarised ZIPs and hashes staged.
- **Windows unsigned distribution approved:** founder explicitly approved public distribution of an unsigned Windows build following OJP IDE/AI Platform practice; no Authenticode certificate/paid signing required. Native Windows x64 build, clean install/launch/DPAPI/auth/licensing/entitlement/update/uninstall tests, SHA-256 checksums, Microsoft Defender malware scan and dependency scans remain mandatory; SmartScreen warning documented honestly.
- **Linux packaging/smoke hardened:** Linux ARM64 OpenPGP signatures and hashes verified; enhanced `smoke_linux.sh` passed Secret Service `secret-tool` credential round-trip, clean `.deb` install/desktop-entry validation/icon verification/launch/SQLite database creation/uninstall, and AppImage Xvfb launch. Native Linux x86_64 build/sign/smoke and Windows x64 build/smoke run in the release workflow using temporary private draft releases for artifact transport (Actions artifact storage quota unavailable).
- **Windows test fix:** native Windows Rust test `workspace_add_index_search_read_and_remove` normalised native path separators; Windows CI re-run confirms.
- **Legal package refreshed:** `legal/` and website drafts updated for founder decisions, notarised macOS, founder-approved unsigned Windows disclosure, production Stripe configuration/guard and Render hosting; still marked **DRAFT — NOT APPROVED** pending founder/legal review.
- **CI/release workflows:** smoke tests are hard gates (no `continue-on-error`), Windows Defender scan added, Linux smoke includes desktop/credential checks, `assemble_release.py` accepts founder-approved unsigned Windows via `--allow-unsigned-windows` while still requiring macOS notarisation and Linux OpenPGP signing.
- **Native verification and final candidate complete (24 Dec 2026):** Linux x86_64 built natively and OpenPGP-signed/verified (with enhanced smoke including Secret Service credentials and `.deb` install/desktop/launch/uninstall); Windows x64 native build, SHA-256, Microsoft Defender scan, native Cargo tests 86/86 (incl. DPAPI) and clean install/launch/SQLite bootstrap/uninstall smoke passed (unsigned founder-approved); final 14-artefact/49-file assembly verified (`SHA256SUMS` 14, `SHA256SUMS-linux.txt`+`.asc` 8, signed 5-platform update manifest, SBOM, secret scan), refreshed in private draft release; website feature branch `feature/ojp-work-cross-platform` updated/pushed with signed update manifest source gated on approval and 110 tests passing. Remaining: approved live smoke test, founder legal approval, final public launch/visibility approval.

### Added — cross-platform desktop and release engineering (24 December 2026)

- **Platform abstraction:** new `platform` module for home-directory resolution (`USERPROFILE`/`HOMEDRIVE`/`HOMEPATH` fallback on Windows), platform default Python (`python3` on Unix, `python` on Windows), default local model folders (including LM Studio paths per OS), filtered shell environments, Windows process launch/console hiding and stdio MCP shim resolution; `models_manager`, `db`, `state`, `documents`, `research`, `tools`, `security` and `secrets` updated to use it.
- **Credential storage hardening:** fixed Windows DPAPI imports/creation flags and `LOCALAPPDATA` fallback with a native Windows DPAPI round-trip test; Linux Secret Service via `libsecret-tools`/`secret-tool` retains explicit error with no plaintext fallback; macOS Keychain round-trip test retained. Key hints redact all but four characters.
- **Windows command/MCP support:** `cmd.exe /D /C` via `COMSPEC`, taskkill process-tree cancellation, `.cmd`/`.bat` MCP shim resolution through `cmd.exe /D /S /C`, and conservative Windows destructive/privileged/network command classification in the deterministic permission classifier.
- **Windows/Linux Tauri bundles:** `tauri.conf.json` now targets all platform bundles with macOS hardened runtime, Windows current-user NSIS + WebView2 download bootstrapper + SHA-256 timestamp config, and `homepage`; frontend build creates `dist/` for clean checkouts (fixes Vite 7 empty-out-dir failure).
- **Signed updates:** new `updates` Rust module with Ed25519-signed release manifest verification, version/prerelease comparison, platform artifact selection, HTTPS/loopback-debug enforcement, capped streaming download into app data, SHA-256 verification and safe filenames; new commands `check_for_update`/`download_update`; new dedicated update signing key (public key committed at `src-tauri/resources/update_public_key.txt`, private key stored outside repo mode `0600`); Settings → Updates UI with user-initiated check, verified download, release notes and reveal-in-folder support; no silent installation or background polling. `scripts/update_manifest.py` builds/signs/verifies manifests.
- **Packaging and signing scripts:** `scripts/package_macos.sh` extended for arm64/x64/Universal, Developer ID verification, honest `BUILD-INFO` and `scripts/notarize_macos.sh` (notarytool/stapler/Gatekeeper) when credentials exist; `scripts/package_windows.ps1` (NSIS installer + portable ZIP, optional PFX import/Authenticode signing/verification, checksums, secret scan); `scripts/package_linux.sh` (AppImage/deb/rpm/tar.gz, native host/arch checks, optional OpenPGP signing, no unsigned ambiguity); `scripts/sign-linux-release.sh` and `scripts/verify-linux-release.sh` plus pinned `keys/ojp-release-signing-key.asc` and `LINUX-SIGNING.md`; `scripts/assemble_release.py`, `scripts/verify_release.py` and `scripts/smoke_{macos,linux,windows}` scripts; `verify_checksums.sh` supports Linux `sha256sum`. macOS **Universal (x86_64+arm64)** DMG/ZIP was built, Developer ID signed and smoke-tested alongside the arm64 candidate. Linux ARM64 AppImage/deb/rpm/tar.gz were built natively in an Ubuntu 24.04 arm64 container, signed/verified with the existing OJP release key (keychain custodian passphrase, never printed), passed 84 Rust / 26 sidecar / 46 licensing tests and launched headlessly under Xvfb.
- **CI/CD:** GitHub Actions `ci.yml` now runs frontend/licensing, Rust matrix (Ubuntu 24.04, Windows, macOS 14), Python sidecar matrix, security/dependency/licence/advisory scanning, and a manual Linux package smoke job; new manual `release.yml` builds macOS Universal, Windows x64 and Linux x86_64 (optional self-hosted ARM64 jobs), generates SPDX SBOM, runs smoke tests, supports optional signing/notarisation secrets and assembles/signs/verifies a draft release in private `ojp-work-releases` only with explicit inputs/tokens.
- **Website (prepared locally, not deployed):** OJP Work product data now covers macOS Universal/Apple Silicon/Intel, Windows x64/ARM64, Linux x86_64/ARM64; added local OS/architecture detection and download tabs/artifact matrix with pending-approval gating, requirements, install/verification steps, EULA draft page and cross-platform privacy/terms/refunds updates; 110 website tests passing.
- **Legal/operations docs:** consolidated draft legal review package in `legal/` (EULA, Terms, Privacy Notice, Acceptable Use/AI Disclosure, Subscription/Refund/Support, review checklist — not legally approved); updated `LIVE_SMOKE_TEST_PLAN.md` for single-subscription cross-platform verification; added `PLATFORM_PARITY.md`, `CROSS_PLATFORM_BUILD.md`; updated README/INSTALLATION/KNOWN_LIMITATIONS/TESTING/SUBSCRIPTIONS/SECURITY/API/MODEL/THIRD_PARTY docs.
- **Production Stripe key & webhook follow-up (24 Dec 2026; policy superseded by founder reuse approval):** inspected existing Render shared production env: existing `OJP Licensing – Production` restricted live key present (`rk_live_`, not in repo); non-financial API probes verified broad account-wide write permissions. Engineering initially assessed the shared key as unsuitable for least-privilege/isolation reasons and recorded minimum permissions for a separate key; **the founder subsequently overrode that assessment on 24 Dec 2026 and approved reuse of the existing shared key** with isolation controls in place and no new key created/rotated/modified (see launch preparation section above and `STRIPE_PRODUCTION_APPROVAL.md` §5). Registered dedicated live OJP Work webhook endpoint `we_1Uq9UJBgd75dgB1CbrrR9keV` at `https://work-licensing.ojpapps.com/webhooks/stripe` (11 events), stored its dedicated signing secret in Render secret env `OJP_WORK_PROD_LIVE_STRIPE_WEBHOOK_SECRET`, then activated it in the production env JSON at approved reuse; existing shared webhook `we_1UiYvbBgd75dgB1CVL1P0XXB` and all existing products/prices/subscriptions/portal configs untouched.
- **Tests:** Vitest 140 (added update UI test); Rust 86 on macOS local and 84 in native Linux ARM64 container (added platform, update manifest/signature/tamper, classifier/tilde and hint tests; Windows DPAPI test compiled for native Windows CI); sidecar pytest 26 and licensing pytest 46 passed on macOS and in Linux ARM64 container; Playwright 23; website 110. Linux package smoke passed (metadata, extraction, 15s Xvfb launch). Existing staging/test-mode/licensing verification unchanged.

### Added — production readiness follow-up (24 December 2026)

- Owner confirmed OJP Applications Ltd is not UK VAT registered; prices remain in GBP with no VAT added. Added configurable tax flags (`OJP_WORK_STRIPE_AUTOMATIC_TAX=false`, `OJP_WORK_STRIPE_TAX_ID_COLLECTION=false`, `OJP_WORK_BILLING_ADDRESS_COLLECTION=required`), tax `unspecified` prices, and a default GB sales allow-list enforced at checkout and in signed webhooks. Documented future VAT/international tax migration in `TAX_CONFIGURATION.md`.
- Created live Stripe products/prices via Stripe MCP (Professional `prod_VrkzI4TIMpYOJg` with monthly/annual prices; Business `prod_VrkzfI1vtYJRhs` with monthly/annual prices; all GBP recurring count 1, `tax_behavior=unspecified`) and dedicated non-default live Customer Portal configuration `bpc_1Uq1VsBgd75dgB1C9V72XkF9`; generic shared default configuration created because live account had none.
- Re-ran complete real Stripe test-mode lifecycle under final no-VAT config (checkout £19.99 tax 0, portal upgrade/downgrade/cancel, test-clock renewal/failed payment/grace, revocation, production-key Rust verification).
- Implemented persistent SQLite-backed rate limiting (survives restart), actual Google Workspace SMTP delivery verification accepted by Google, security assessment, live smoke test plan and updated operations/runbook.
- Built Developer ID signed (hardened runtime + timestamp) macOS app/DMG with secret scan; prepared initial private release repository `ojp-work-releases` tag `v0.9.0` with checksums, licence, notices and BUILD-INFO (notarisation later completed using existing authorised App Store Connect credentials; assets refreshed in the launch preparation update above).
- Added OJP Work to ojpapps.com product catalogue, home page, footer, screenshots, pricing and legal pages (`/ojp-work/`, `/ojp-work/privacy`, `/ojp-work/terms`, `/ojp-work/refunds`), with policies proposed for founder/legal review; website deployed via Vercel.
- Deployed staging (`https://work-licensing-staging.ojpapps.com`) and production (`https://work-licensing.ojpapps.com`) inside the existing paid OJP Licensing Render service using host-routed proxy (`/Projects/ojp-licensing` main `2dcd32c`), with separate OJP Work SQLite DBs/processes/clean env JSONs; existing shared `licensing.ojpapps.com` service unchanged. Staging passed the full hosted test-mode lifecycle including real SMTP delivery + IMAP verification, Checkout total £19.99/tax 0, signed webhook activation, invoice, production-key entitlement and portal session.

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
- Tests: 139 Vitest, 73 Rust, 26 sidecar pytest, 46 licensing pytest and 23 Playwright tests passing locally; website tests 109 passing.

### Security

- Account passwords and session tokens hashed at rest; session tokens stored in OS credential store for release desktop builds and stripped before renderer responses.
- Live Stripe keys refused unless `STRIPE_MODE=live` and `OJP_BILLING_ALLOW_LIVE=true`; no Stripe secret keys in desktop.
- Portal and invoice endpoints scoped to the authenticated account's own Stripe customer.

### Fixed after real Stripe test-mode verification

- Checkout sessions now set `customer_update.address=auto` and `customer_update.name=auto`, required by Stripe when automatic tax and tax-ID collection are enabled for an existing customer.
- Period-end cancellations are recognised from both `cancel_at_period_end` and Stripe's `cancel_at`/`canceled_at` representation; immediate cancellation sends a cancellation notice before the expiry notice, once per subscription.
- Container path handling no longer assumes a repository parent above `/app`; the Docker image copies the single-source `plans.json` and was smoke-tested with `/health` and `/api/plans`.

### Not done in this change

- Superseded by the launch preparation update above: production live Stripe configuration (founder-approved shared key reuse) with dedicated active live webhook and checkout guard is deployed; Apple notarisation/stapling is complete; no live Stripe charge exists and approved live smoke test, final public launch/visibility and founder legal review remain outstanding (`LIVE_SMOKE_TEST_PLAN.md`, `RELEASE_READINESS.md`).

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
