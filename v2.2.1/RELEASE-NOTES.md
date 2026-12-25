# OJP Work 2.2.1 — Agent Workspace and Tool Hotfix

**Product:** OJP Work  
**Company:** OJP Applications Ltd  
**Release date:** 25 December 2026  
**Desktop version:** 2.2.1  
**Mobile source version:** 2.1.0 (unchanged)  
**Licensing service:** 1.5.0 (unchanged)

## Why this hotfix exists

After the 2.2.0 release, running an Autonomous/agent task from an old conversation with no workspace could show a completed task reporting:

> No shell, `cd`, or directory-listing tool is available — only `inspect_process_output`, `create_document`, `web_fetch`, and `web_search` are provided.
> No workspace is authorised for this task (`WORKSPACE: none`).

Root causes found and fixed:

1. Opening a legacy conversation with `workspace_id: null` (or an archived workspace) in 2.2.0 cleared the active workspace selector and persisted `active_workspace_id: null`. New tasks then carried no workspace, so the deterministic tool filter removed every tool marked `requires_workspace` (including `run_command`, `list_directory`, `read_file`, `create_file`, `edit_file`, `run_tests` and git tools).
2. The backend did not fall back to the active/default workspace when a task was created or resumed without one.
3. `list_directory` (and search tools) rejected the documented root path `.` with `Path must not be empty`, so listing the workspace root could fail even with a workspace.
4. Tasks left in `Created` by the older crash before their background run started were never recovered at startup.

## Fixes

- Opening an unbound or archived-workspace conversation now falls back to the current active/default workspace (without reactivating the archived workspace); `active_workspace_id` is not cleared.
- `sendMessage` resolves and persists the active/default workspace before creating conversations or tasks, with automatic default provisioning if none exists.
- Backend `record_task` assigns the active or default workspace when none is supplied; `create_task_impl` binds legacy conversations to the task workspace; `run_task_inner` repairs existing/resumed tasks and their conversations before loading the workspace and tools.
- `list_directory`, `search_files` and `search_file_contents` accept `.`/empty as the authorised workspace root.
- Startup recovery moves orphaned `Created` tasks to `Paused` with a clear "Interrupted before the task started" message so they are resumable.
- No changes to pricing, product IDs, subscriptions, accounts, legal terms or mobile source.

## Verification

- Rust: **125 passed** (includes end-to-end autonomous task with default workspace exposing `run_command`/`list_directory` and listing real workspace files, old task repair when run, legacy conversation binding, root-listing fix, orphaned task recovery, and the existing crash/workspace/conversation suites).
- Frontend: typecheck/lint pass; **171 Vitest tests passed** (legacy conversation/default-workspace fallback tests added).
- Browser e2e, Python, Android/iOS suites unchanged from 2.2.0 and re-verified where applicable; release artefacts re-built, signed/notarised/verified and published as `v2.2.1` with refreshed website/update feed.

## Upgrade note

After installing 2.2.1, open the previous stuck task and click Resume (or start a new task). Orphaned tasks from older crashes will appear Paused with an explanation instead of remaining Created. To let the agent work on a project such as `~/Projects`, select or create a workspace pointing at that folder in the header/Workspaces view; the default workspace only authorises its own folder.
