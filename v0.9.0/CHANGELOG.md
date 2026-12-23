# Changelog

All notable changes are documented here. Versions follow semantic versioning; 0.9.x is a commercial release candidate.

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
- Subscription plans in `plans.json`: Community, Professional (£14.99/month or £149.99/year), Business (£29.99/month or £299.99/year), Enterprise (custom). Offline Ed25519 licence verification with 14-day grace, plan gating and test helpers.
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
