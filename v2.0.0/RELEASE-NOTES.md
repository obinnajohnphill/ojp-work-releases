# OJP Work 2.0.0 — AI Workforce Release Notes

**Product:** OJP Work (singular)  
**Company:** OJP Applications Ltd  
**Positioning:** Your AI Workforce. Anywhere.  
**Release date:** 25 December 2026

## Highlights

- **AI employee catalogue:** Ten official profiles seeded locally — Personal Assistant, Research Analyst, Business Manager, Credit Controller, Financial Analyst, Marketing Manager, Sales Assistant, Recruitment Assistant, Software Engineer and Document Specialist — with explicit instructions, allow-listed tools, plan gates, budgets and approval policy.
- **Custom AI employees:** Local versioned profiles with validated tools, optional plan feature requirement, execution limits, strict/standard approvals and output format. Built-ins are read-only and cannot be deleted or grant permissions.
- **Work and Team modes:** Work mode executes a bounded multi-step objective for a selected employee with explicit approvals for consequential actions. Team mode requires Business and coordinates sequential specialist roles with a reviewer consolidation step.
- **Projects and local usage:** Persistent local projects with reusable instructions/workspace context; local usage ledger for task/tool/chat tokens, tool calls and duration by employee, project and model; optional monthly token budget (0 = no cap).
- **Workflows and marketplace:** Eight commercial workflow templates plus retained repository/research templates; monthly schedule support; first-party Marketplace surface with third-party publishing feature flag disabled.
- **Existing functionality preserved:** Chat, Plan, Assisted, Autonomous, Read-only, Local-only, Coding agent and Research, documents, research, MCP, 27-market billing, offline entitlements, export/deletion and existing customer pricing.
- **Native mobile source 2.0.0:** iOS and Android source add official AI employee catalogue, plan checks and one-shot `runEmployee` briefs through the user's configured provider. Existing identifiers and four subscription products preserved.

## Compatibility and billing

- Existing Stripe/App Store/Google Play product identifiers, plan keys and prices are unchanged.
- Desktop `plans.json` version is 2.0.0 with updated feature descriptions and additive AI employee wording; the licensing service reports version `1.4.0` and serves the updated plan metadata.
- No new paid infrastructure, API credits, pricing or customer migration was introduced.
- New app database migration v3 is additive/backward-compatible (`projects`, `ai_employees`, `ai_employee_versions`, `usage_events` and nullable associations).

## Security and privacy

- Employee tool allow-lists and strict approval policies are enforced in Rust before execution.
- Employee/project instructions are configured data wrapped as untrusted content; they cannot override security rules, tool policy, approvals or entitlements.
- Usage records, employee profiles and project data stay local; mobile AI employee briefs are sent only to the user's selected provider with the employee instructions.
- Privacy Notice, product privacy note and website policy were revised for 2.0.0 workforce data; legal package remains founder-approved, not independent legal advice.

## Explicit limitations / deferred scope

- No server-side agent execution after the desktop app closes; scheduled workflows run only while the desktop app is open. Mobile has no background execution or tool loop.
- Team mode is sequential, not parallel; no unbounded autonomous remediation.
- OAuth connector suite beyond MCP is not implemented; Marketplace shows first-party official profiles only with third-party publishing disabled.
- Multi-user organisations, shared workspace sync and RBAC administration are not implemented; projects/custom employees/usage are local-device records.
- Workflow builder is structured prompt/schedule/employee/project selection; visual branching, document-upload, webhook and email triggers are not implemented.
- Windows x64 2.0.0 is cross-compiled from the tested Rust source and signed/notarisation rules are unchanged (unsigned founder-approved); native Windows smoke/tests were not re-run for this release and this is disclosed on the download page.
- See `KNOWN_LIMITATIONS.md`, `docs/OJP_ECOSYSTEM_INTEGRATION.md`, `docs/OJP_WORK_2.0_LAUNCH_KIT.md` and `docs/OJP_WORK_2.0_IMPLEMENTATION_CHECKLIST.md`.
