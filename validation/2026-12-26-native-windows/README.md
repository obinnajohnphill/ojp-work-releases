# Native Windows validation evidence — 26 December 2026

GitHub Actions run: https://github.com/obinnajohnphill/ojp-work-releases/actions/runs/52023589773
(workflow `.github/workflows/windows-validation.yml`, head `f91f7d3`, runner
`windows-latest`, Windows Server 2025 Datacenter build 26100, 16 GB RAM,
WebView2 158.0.4370.61, Python 3.12.10).

Result: **WINDOWS_NATIVE_VALIDATION_PASSED** at 2026-12-26T23:22:16Z.

- **OJP Work 2.3.0 → 2.4.1:** installed 2.3.0, launched, schema 7 database;
  installed 2.4.1 setup over it, launched, schema migrated to 8, default
  provider migrated `ollama` → `ojp-auto`, `default_model=auto`,
  `inference_policy=ojp-only`, `external_providers_enabled=false`, workspace
  count/ID preserved; uninstall succeeded; portable ZIP launched with schema 8
  and `ojp-auto` default. Installed SHA-256 matched published values.
- **OJP IDE 1.2.0 → 1.3.1:** 1.3.1 NSIS installer installed (1.3.0 crashed with
  `0xC0000005`), product version `1.3.1.0`, launched title `OJP IDE`, embedded
  `app.asar` registry `2026.12.26.2` and OJP Vision entry present, cached
  registry version `2026.12.26.2`, legacy and explicit-external profiles
  launched, uninstall succeeded. Installer SHA-256
  `016f99878d5448082015b4ee5bfd8d5937fc728493a22891323baef37a983bee`.
- **OJP AI Platform 1.0.7 → 1.2.0:** installed 1.0.7, launched, existing config
  and database present; 1.2.0 installed over it, launched with bundled backend;
  backend selftest `1.2.0`, `/health` `1.2.0`/`STRICT_LOCAL`/`ojp-auto`;
  installed registry `2026.12.26.2`; `/admin/ai/config` reports
  `model_selection=ojp-auto`, `external_providers_enabled=false`,
  `vision.capability_available=true`, `vision.approved_for_deployment=true`,
  default reranker strategy `ojp-embedding-lexical-v1`; embedded Python
  3.12.7; uninstall succeeded. Installer SHA-256
  `b4cfd721d4a3b2c5bce5951bb9409dbb3509e4d89d714ae2985f4d01152a7685`.
- **Microsoft Defender:** custom scans completed for all three installed
  directories with `threatCount=0` (`defender-*.json`). The GitHub-hosted
  runner had antivirus/antispyware enabled and real-time protection disabled by
  the runner platform; signatures were current on the runner. This is a custom
  scan on a GitHub-hosted runner, not a guarantee against all malware.
- No Authenticode signing certificate was used; Windows installers remain
  unsigned under founder-approved policy. No paid infrastructure was purchased.
