# OJP Work 2.2.0 — Stability, Workspaces and Conversation Continuity

**Product:** OJP Work (singular)  
**Company:** OJP Applications Ltd  
**Positioning:** Your AI Workforce. Anywhere.  
**Release date:** 25 December 2026  
**Desktop version:** 2.2.0  
**Mobile source version:** 2.1.0 (iOS build 3, Android versionCode 3)  
**Licensing service:** 1.5.0 (unchanged)

## Highlights

- **Fixed automated-service and background task crashes:** processing a task or workflow from a synchronous Tauri command could call `tokio::spawn` outside a Tokio runtime context and panic with `there is no reactor running`. Release builds aborted the whole app. Background spawning now uses the current runtime when present and falls back to Tauri's managed async runtime; release builds unwind and task/workflow/chat panics are contained, converted into a visible `Failed` state or error event, and recorded in local diagnostics. The exact panic was reproduced in a regression test before the fix.
- **Full workspace management:** dedicated Workspaces view and header selector with create, edit, validate folder, native folder picker, set default, archive/restore, remove from OJP Work, open folder and recovery for unavailable paths. Archive and remove never delete folders or user files. Invalid relative paths, filesystem roots, files, unwritable locations and duplicate paths are rejected with actionable errors. Workspaces store description, instructions and a default model; switching workspace starts a new conversation draft and preserves the previous conversation in its historical workspace.
- **Automatic default workspace provisioning:** first launch (or an empty workspace list) provisions a writable default `Personal Workspace` at `Documents/OJP Work/Workspaces/Personal`, falling back to the platform application data directory when Documents is unavailable. Removing the last workspace or booting with none triggers safe provisioning. Existing workspaces are preserved untouched.
- **Conversation history, restoration and continuation:** conversations are clickable in the sidebar with search, rename, pin, workspace filter, archive/restore and delete. Opening a conversation restores its workspace, model, mode, project, linked employee/task, messages, attachments and deliverables, with explicit loading, error and retry states. Follow-up messages continue the same conversation and include prior chat/agent history within a bounded context budget. Old conversations tied to an archived workspace do not reactivate the archived workspace. Conversations can be exported as local Markdown files.
- **Local privacy-conscious diagnostics:** sanitised panic records and bounded application event logs are written locally; Settings provides a user-initiated JSON diagnostic export in the local `exports` folder. Conversation text/titles, workspace file contents, API keys, tokens, passwords and customer account data are excluded or redacted. Nothing is uploaded automatically.
- **Mobile 2.1.0 workspace parity:** native iOS and Android apps add local workspace management in app-private storage, automatic default workspace provisioning, migration of legacy per-app data into the first workspace, workspace-scoped conversations/tasks/documents and workspace instructions in prompts. Android versionCode 3 / versionName 2.1.0 and iOS 2.1.0 build 3 are versioned, built and tested. Android 2.1.0 (3) was uploaded to Google Play production; iOS 2.1.0 build 3 was uploaded, processed `VALID` and submitted for App Review. iOS 2.1.0 is not public until Apple approves and releases it; the previously pending iOS 2.0.0 build 2 submission was inspected (`WAITING_FOR_REVIEW`) and withdrawn before replacement. Android 2.0.0 remains the verified public Play release until Google approves 2.1.0.
- **Additional hardening:** document generation writes into the active workspace `artifacts` folder with workspace metadata; archived/missing/read-only workspaces are rejected for new tasks, conversations and documents; workspace context is wrapped as untrusted data for prompts; database migration v6 adds workspace metadata and conversation archive state; release profile uses `panic = "unwind"` with panic containment.

## Preserved compatibility

- Official OJP Work name, logo, identifiers (`uk.co.ojpapplications.ojpwork`; desktop `com.ojpapps.ojpwork`), deep links, API namespaces, store records, download channels, signing identities and existing subscription product IDs/prices are preserved.
- Desktop version bumped to 2.2.0; plans metadata version bumped to 2.2.0 with feature keys and prices unchanged; licensing service remains 1.5.0. No customer accounts, subscriptions or data were migrated, repriced or deleted.
- Database migration v6 is additive and preserves existing workspaces, conversations, messages, tasks and settings; v4/v5 workflow/Team schema is retained.

## Explicit limitations / deferred scope

- **Windows x64 2.2.0:** cross-compiled with `cargo-xwin` from tested Rust source, unsigned founder-approved; native Windows Defender/tests/install/launch smoke were **not** run because no native Windows environment is available and GitHub Actions remains billing-blocked. SmartScreen may warn; never disable Windows security protections.
- **Mobile availability:** Android 2.1.0 (3) was submitted to Play production and is awaiting Google review; the public Play release verified during this release remains 2.0.0 (2). iOS 2.1.0 build 3 is `WAITING_FOR_REVIEW` and is not publicly available or linked on the website; do not claim iOS availability until Apple approves and releases it. Mobile workspaces are app-private sandbox folders, not arbitrary user-selected filesystem folders; mobile background/remote execution and push notifications remain unimplemented.
- **Server-side execution:** still not activated in production (`OJP_SERVER_TASKS_ENABLED=false`); no closed-app autonomous tool execution or hosted model credits.
- **Organisations, connectors and marketplace:** organisation/RBAC remains backend-only with no desktop/mobile sync UI; OAuth connectors and third-party marketplace remain disabled frameworks pending credentials, approvals and independent legal/tax review.
- **Legal:** privacy notice revised for 2.2.0 workspace management, default workspace location and local diagnostics; founder-approved, not independent legal advice. Independent legal/tax/regulatory review remains outstanding.
- **Transactional email:** authenticated `hello@ojpapps.com` sender remains blocked on a Workspace credential; current sender remains `ojp.applications@gmail.com` with Reply-To `hello@ojpapps.com`.
- **Payments:** no live charge was created; founder waiver remains; existing 27-market pricing unchanged.
- **Known product boundaries:** no OS-level command sandbox; no visual drag-and-drop workflow builder or live inbound webhook/email/connector listeners; Python document helpers are not bundled; browser demo is simulated and makes no network calls; updates are user-initiated only.

See `KNOWN_LIMITATIONS.md`, `docs/OJP_WORK_2.2_QA_REPORT.md` and `docs/OJP_WORK_2.2_IMPLEMENTATION_TRACKER.md`.
