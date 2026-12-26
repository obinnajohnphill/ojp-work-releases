# OJP Work 2.3.0 — Legal Review Status

**Release date:** 26 December 2026 UTC  
**Company:** OJP Applications Ltd  
**Status:** Founder-approved package with the 2.2.0 privacy-notice accuracy revision (unchanged for 2.3.0); **not independent professional legal review or legal advice**.

## Published documents

- Terms of Service: https://ojpapps.com/ojp-work/terms
- End User Licence Agreement: https://ojpapps.com/ojp-work/eula
- Privacy Notice: https://ojpapps.com/ojp-work/privacy
- Subscription, Cancellation, Refund, Support and Licence Policy: https://ojpapps.com/ojp-work/refunds

## What changed for 2.3.0

No new data flows, pricing, product identifiers, subscription products or legal text changes were introduced for 2.3.0. The existing 2.2.0 Privacy Notice accuracy revision describes the default workspace folder under `Documents/OJP Work/Workspaces/Personal` (with application-data fallback), local workspace metadata, documents saved into the active workspace `artifacts` folder, and privacy-conscious local panic/event diagnostic logs with user-initiated sanitised export and no automatic upload. Version 2.3.0 adds structured local error/outcome records and local task lifecycle events in the existing SQLite database, plus task retry/resume controls; these remain local to the device and are not uploaded. The native mobile source 2.1.0 local workspace storage remains described as app-private on-device storage. Commercial terms, pricing, product identifiers, subscription products and 27-market billing disclosures are unchanged from the approved 24–25 December 2026 package.

## Approval status and limits

The package remains approved by the founder of OJP Applications Ltd for publication under the founder's written instruction, subject to accuracy against the implemented product and agreed commercial terms. Independent professional legal review has **not** been obtained. Marketplace developer/user terms, DPAs and connector/OAuth regulatory and tax review are outstanding before public activation. Unresolved review points remain in the source repository `legal/REVIEW_CHECKLIST.md` and `legal/LEGAL_ADVISER_HANDOVER.md`. Founder approval is not independent legal review, certification or legal advice.

The privacy notice continues to disclose the authenticated transactional email sender limitation (`ojp.applications@gmail.com` with `Reply-To: hello@ojpapps.com` pending a Workspace credential), 27 supported billing markets, founder-waived live payment smoke test with zero live charges, and retention/backup details. No live OAuth connectors, server-side task execution, marketplace payouts or organisation client sync are claimed.
