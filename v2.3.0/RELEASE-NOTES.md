# OJP Work 2.3.0 — Execution Reliability and Performance Release

**Product:** OJP Work  
**Company:** OJP Applications Ltd  
**Release date:** 26 December 2026 UTC  
**Desktop version:** 2.3.0  
**Mobile source version:** 2.1.0 (unchanged)  
**Licensing service:** 1.5.0 (unchanged)

## Why this release exists

Production 2.2.1 task histories and diagnostics showed four Work/Autonomous tasks running for more than 40 minutes with repeated `Unrecognised action ''` protocol events, a document-generation task reporting `Completed` after the document helper failed with a Python 3.9 `SyntaxError`, and completed task reports persisted to SQLite but never appearing in the open conversation. Investigation identified eleven defects across the execution engine, database lifecycle, completion delivery, timeouts/watchdogs, document helper and frontend event handling.

## Root causes fixed

1. **Final response not shown live:** task completion inserted the assistant message and emitted only `conversation://updated`; the open conversation handler refreshed the conversation list but not its messages. Nothing emitted `message://created`, so the report only appeared after reopening the conversation.
2. **Python 3.9 document helper crash:** `sidecar/document_tool.py` used a backslash inside an f-string expression (valid only on Python 3.12+). The app launched with macOS's `/usr/bin/python3` (3.9), so every `create_document` call failed while the model still reported success.
3. **Unbounded protocol-error loops:** malformed JSON replies (missing/empty action, nested tool-call shapes, wrong keys) were fed back without the raw response or a convergence limit; a 30B local model took 2–4 minutes per call and repeated the same error 6–12 times.
4. **False completion after failed tools:** a model final answer after every tool call failed still produced `Completed` with zero verified deliverables.
5. **No deterministic terminal summary:** budget exhaustion, protocol loops and cancellations ended with `Blocked`/no final report or closure message.
6. **No heartbeats, leases or watchdog:** workers were tracked only in memory; a vanished worker left a task `Running` indefinitely; startup recovery marked active work `Paused` without a closure message.
7. **Slow cancellation:** provider HTTP requests were awaited without selecting on the cancellation token, and `cancel_task` returned while the task was still running (measured 800 ms to reach terminal in the baseline scenario).
8. **No model/tool deadlines:** task time budgets were checked only between iterations; a stalled model or tool could outlive the task deadline (only a 600 s HTTP timeout existed).
9. **No complexity routing:** every task paid for a separate planning model call regardless of size, and default budgets allowed 45-minute loops on simple objectives.
10. **Plain-string errors and no retry:** failures lacked structured IDs, categories, retryability, explanations and correlation IDs; failed/interrupted tasks had no Retry control and retry would have overwritten history.
11. **Ad-hoc lifecycle states:** transitions were not validated or recorded with from/to timestamps, phase, step state, retries, outcomes and deliverables.

## What changed

### Explicit lifecycle state machine (migration v7)

- Added `src-tauri/src/task_state.rs` with 19 canonical states: `Created`, `Queued`, `Validating`, `Planning`, `Running`, `Executing tool`, `Waiting for model`, `Waiting for approval`, `Waiting for external dependency`, `Retrying`, `Paused`, `Verifying`, `Finalising`, `Completed`, `Partially completed`, `Failed`, `Timed out`, `Cancelled`, `Interrupted`.
- Every persisted transition is validated, recorded with from/to status, timestamp, phase, terminal flag and duration, and exposed through task events.
- Added SQLite commands/runtime tracking for `phase`, `heartbeat_at`, `lease_expires_at`, `error_json`, `outcome_json`, `complexity`, `attempt`; legacy `AwaitingApproval` maps to `Waiting for approval` and `Blocked` maps to `Failed` without deleting data.
- Optional `max_concurrent_tasks` setting uses real `Queued` state and releases Team parent slots before spawning branches (no deadlock).

### Reliable completion and closure delivery

- Completion is idempotent and atomic: terminal status, deterministic outcome, status event, terminal event, `task_finished` event and the closure assistant message (`task-final-<task id>-a<attempt>`) are written in one database transaction.
- The final message emits `message://created` with the full message plus `conversation://updated`; the frontend upserts it immediately and also reloads active messages on conversation/task events and a 4-second Tauri reconciliation timer, so lost/duplicate events and restarts heal from persisted state.
- Every terminal outcome (Completed, Partially completed, Failed, Timed out, Cancelled, Interrupted) has a deterministic report built from verified database records when no model report exists, plus a standard Outcome section showing status, completed timestamp, duration, steps, succeeded/failed operations, verified deliverables, limitations and next actions.
- `outcome_json` persists outcome metadata; the task card and activity panel display it, including deliverables and limitations. Retry preserves every previous closure message (attempt-scoped deterministic IDs) and never removes history.

### Protocol, routing, budgets and verification

- Parser accepts common local-model variants (direct tool-name actions, nested `tool_calls`/`function_call`, flat top-level arguments, report/final aliases) and rejects plain-text tool markup (`<create_file>`, `<atem:parameter>`, etc.).
- Invalid replies capture a redacted raw preview and feed it back; two consecutive protocol errors stop the step with a structured `protocol` error and deterministic partial/failure summary.
- Identical tool calls repeat detection (default 3) stops loops; per-step iteration, tool-call, token, wall-clock and model-call deadlines are enforced; model calls are cancellable and abortable on timeout/cancel; tools have an outer deadline.
- Complexity routing: `simple` tasks skip the planning model call and run with tighter bounds (≤2 steps, ≤10 tool calls, ≤6 iterations, ≤15 minutes, ≤120k tokens); `moderate` bounds to ≤6 steps/25 calls/8 iterations/30 minutes/250k tokens; `complex` uses configured bounds. Objective heuristics are deterministic and unit-tested.
- Context window budgets apply to rendered tool history based on `context_tokens`; model suitability checks reject obviously non-chat/embedding models with an explanation before any call and never silently switch providers.
- Verification: if every tool call in a run failed, the task becomes `Partially completed` with a `verification` structured error and limitation instead of false `Completed`.

### Structured errors, recovery and watchdog

- Structured error payloads include error id, task id, step, category (`provider`, `timeout`, `protocol`, `validation`, `policy`, `entitlement`, `budget`, `loop`, `stalled`, `interrupted`, `cancelled`, `internal`, …), sanitised message/details, user explanation, retryable flag, timestamp and correlation id; persisted in `error_json` and emitted live.
- New `retry_task` command/UI action restarts Failed/Timed out/Cancelled/Partially completed/Interrupted tasks with a fresh `RunState`, attempt increment, audit entry and preserved conversation history (explicit Retry, never automatic for consequential actions).
- `resume_task` accepts Paused and Interrupted; startup recovery marks active tasks `Interrupted` with deterministic closure message and preserves operations/deliverables/history; pending approvals are closed.
- Heartbeat task renews `heartbeat_at`/`lease_expires_at` every 10 s (configurable); background watchdog every 10 s recovers tasks whose lease/worker vanished to `Interrupted` without touching live workers; run cleanup uses RAII guards even on panic.
- Cancellation updates the task to `Cancelled` immediately (idempotent, atomic), cancels provider streams/approvals/child Team tasks and stops timers; measured 1 ms average latency vs 800 ms baseline.

### Document helper and Python compatibility

- Fixed `sidecar/document_tool.py` f-string backslash for Python 3.9 compatibility and added a regression test executing the embedded helper with `/usr/bin/python3` to create PDF, Markdown, text, HTML, CSV, JSON and LaTeX files.

## Measured results

Twelve representative benchmark scenarios × 9 runs (108 task runs per measurement) against a scripted local OpenAI-compatible provider, with identical harness for baseline (2.2.1 commit `997b461`) and 2.3.0 (commit `f8bdb54`), plus a 72-run failure-injection/stress suite.

| Scenario | Baseline status | 2.3.0 status | Avg ms before → after | Model calls before → after | Live closure events before → after | Notes |
| --- | --- | --- | ---: | ---: | ---: | --- |
| document_summary | Completed ×9 | Completed ×9 | 28.8 → 32.2 | 3 → 2 | 0 → 1 | Planning call skipped |
| file_generation | Completed ×9 (tool failed) | Completed ×9 | 48.2 → 74.2 | 3 → 2 | 0 → 1 | Tool failures 1.0→0.0; verified deliverables 0.0→1.0 |
| multi_document_analysis | Completed ×9 | Completed ×9 | 37.8 → 45.3 | 4 → 4 | 0 → 1 | |
| research | Completed ×9 | Completed ×9 | 26.1 → 32.1 | 3 → 3 | 0 → 1 | |
| software_engineering | Completed ×9 | Completed ×9 | 33.6 → 37.4 | 3 → 2 | 0 → 1 | |
| business_analysis | Completed ×9 | Completed ×9 | 16.0 → 22.9 | 3 → 3 | 0 → 1 | |
| mcp_tool | Completed ×9 | Completed ×9 | 37.7 → 42.7 | 3 → 3 | 0 → 1 | Mock MCP stdio server |
| multi_agent | Completed ×9 | Completed ×9 | 56.3 → 69.3 | 4 → 4 | 0 → 1 | Parallel Team branches |
| failure_recovery | Completed ×9 | Completed ×9 | 533.3 → 341.8 | 3 → 3 | 0 → 1 | 503 then retry; backoff reduced |
| stalled_task | Running ×9 | Interrupted ×9 | 51.9 → 53.6 | 0 → 0 | 0 → 1 | Watchdog recovered stale worker |
| cancellation | Cancelled ×9 | Cancelled ×9 | 800.7 → 1.0 | 2 → 2 | 0 → 1 | Cancel during in-flight model request |
| app_restart | Completed ×9 (recovered Paused) | Completed ×9 (recovered Interrupted) | 25.2 → 23.7 | 1 → 1 | 0 → 1 | Resumed with preserved history |

Engine overhead for extra lifecycle/audit persistence is 2–13 ms per task in this micro-harness; the larger real-world win is eliminating one 2–4 minute model call for simple tasks and stopping protocol loops after 2 replies instead of 12.

Stress/failure-injection suite (72 runs, 0 failures): rapid cancellation 12/12 with avg 1.67 ms/max 9 ms to terminal, no leaked runners and exactly one closure message; provider retry recovery 12/12; tool loop detection 12/12 stopping within 4 model calls; malformed protocol 12/12 stopping after 2 replies with structured error; model deadline 12/12 within 121 ms max; restart/interruption/resume 12/12 with history preserved.

## Verification

- Rust: `cargo test` — **145 unit tests + 72-run stress/failure-injection suite + 108-run 12-scenario benchmark**, all passing.
- Frontend: `pnpm typecheck`, `pnpm lint` (`--max-warnings=0`), `pnpm test` — **176 Vitest tests passed**, `pnpm build` succeeded.
- Browser end-to-end: `PLAYWRIGHT_CHANNEL=chrome pnpm test:e2e` — **27 passed**.
- Python: `python3 -m pytest -q` — **255 passed**.
- Live local-model smoke (isolated temp DB, real Ollama `ojp-model:latest`, 27.9B): simple autonomous task completed in **44.6 s** with **1 model call** (planning skipped), 0 retries, structured outcome and one closure event.
- Android/iOS native mobile source unchanged (2.1.0); current store state inspected on 25 December 2026: Google Play reports Android 2.1.0 (3) `PUBLISHED`; App Store Connect reports iOS 2.1.0 build 3 `WAITING_FOR_REVIEW` (not public until Apple approves/releases). No mobile build replacement was required.
- Release artefacts: macOS arm64 + Universal Developer ID signed, Apple notarised/stapled, Gatekeeper accepted and smoke-tested; Linux x86_64/ARM64 native Ubuntu 24.04 container builds OpenPGP-signed/verified/smoke-tested; Windows x64 cross-compiled with `cargo-xwin`, unsigned founder-approved, SHA-256 verified (native Windows Defender/tests/smoke not run and disclosed).

## Upgrade notes

- On first launch of 2.3.0, schema migration v7 preserves all workspaces, conversations, messages, task history, operations and deliverables.
- Tasks still active when 2.2.1 closed are marked `Interrupted` with an explanatory closure message and can be resumed or retried from the task card/activity panel. Old `AwaitingApproval`/`Blocked` rows are normalised to `Waiting for approval`/`Failed`.
- No changes to pricing, product identifiers, subscriptions, accounts, workspaces, conversation histories, legal terms or the licensing service.
- Known limitations remain disclosed: server tasks disabled, OAuth/marketplace frameworks disabled, organisation sync UI not implemented, mobile background execution not implemented, no OS-level command sandbox, Python document helpers not bundled (Python 3.10+ optional; core PDF/Markdown/TXT/HTML/CSV/JSON/LaTeX creation works on Python 3.9), Windows native verification unavailable, independent legal review outstanding, transactional sender remains `ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com`.
