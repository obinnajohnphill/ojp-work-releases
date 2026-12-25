OJP Work 2.2.1 — windows-x64
Built by OJP Applications Ltd from tested source (cross-compiled with cargo-xwin; native Windows smoke not re-run for 2.2.1).

Files:
  OJP-Work-2.2.1-windows-x64-setup.exe       NSIS installer (per-user, WebView2 bootstrapper)
  OJP-Work-2.2.1-windows-x64-portable.zip    Portable folder archive
  BUILD-INFO.txt / BUILD-INFO.json         Build, signing and verification summary
  SHA256SUMS                               SHA-256 checksums

Verification:
  Get-FileHash -Algorithm SHA256 * | Format-Table Path, Hash
  Compare SHA-256 values with SHA256SUMS (and release notes).

Signing status: unsigned (founder-approved for public distribution; no Authenticode certificate)
Notarisation status: not applicable
SmartScreen may warn for unsigned builds; do not disable Windows security
protections. Install only from the official OJP release repository and verify
the published SHA-256 checksum first.
