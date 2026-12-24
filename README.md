# OJP Work Releases

Distribution repository for OJP Work by OJP Applications Ltd.

**Status:** private pre-release staging. Visibility change and public distribution require owner authorisation.

## Screenshots

Browser-demo screenshots of OJP Work 0.9.0. Screenshots are from the labelled browser demo backend: responses, tasks, documents, licences and billing data are simulated locally.

### Workspace, activity timeline and approval card

![Workspace chat screenshot](screenshots/workspace-chat.png)

### Account, subscription summary and billing history

![Account screenshot](screenshots/account.png)

### Persistent workflows and templates

![Automations screenshot](screenshots/automations.png)

### Providers and OJP Model RC3 verification

![Models screenshot](screenshots/models.png)

### Deterministic tool permission matrix

![Permissions screenshot](screenshots/permissions.png)

### Generated local artefacts

![Documents screenshot](screenshots/documents.png)

### Agent mode menu

![Modes screenshot](screenshots/modes.png)

## v0.9.0 — macOS release candidate

Files are under [`v0.9.0/`](v0.9.0/):

- `OJP-Work-0.9.0-macos-arm64.dmg` — disk image
- `OJP-Work-0.9.0-macos-arm64.zip` — zipped application bundle
- `SHA256SUMS` — SHA-256 checksums
- `README.txt` — artefact notes
- `CHANGELOG.md` — release changes

Verify checksums:

```bash
cd v0.9.0
shasum -a 256 -c SHA256SUMS
```

### Important caveats

- The 0.9.0 build is **ad-hoc signed only** and is **not notarised**. Gatekeeper will warn or block it on other Macs until signed and notarised with production Apple Developer credentials.
- **Live Stripe billing is not enabled.** Subscriptions are verified offline with Ed25519 tokens; the licensing service and checkout flow have been verified in simulated/test modes (including a complete Stripe test-mode lifecycle). Live catalogue creation, production deployment and production SMTP delivery remain pending owner approval.
- macOS 11+ on Apple Silicon is the validated target.
- The browser demo discussed in the documentation is simulated and is not shipped as the desktop app.
- OJP Model v0.3.0-RC3 support is experimental. No model weights are included.
- Never commit API keys, Stripe secrets, signing keys or customer data to this repository.
