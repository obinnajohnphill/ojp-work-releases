# OJP Work Releases

Distribution repository for OJP Work 0.9.0 by OJP Applications Ltd.

**Status: private pre-release candidate (24 December 2026). Public visibility, public download activation and live customer billing require explicit owner launch approval. Do not publish or announce this repository as a public release yet.**

## v0.9.0 release candidate assets

All files are under [`v0.9.0/`](v0.9.0/). The candidate includes:

| Platform | Artifact | Format | Size | SHA-256 | Signing status |
| --- | --- | --- | ---: | --- | --- |
| macOS Universal | `OJP-Work-0.9.0-macos-universal.dmg` | DMG (`x86_64` + `arm64`) | 23,611,581 bytes | `5b86760a928654e71fd4b48455199c7fcec79905fc8d10e25949d601a272d12a` | Developer ID signed, hardened runtime, timestamp; **not notarised** |
| macOS Universal | `OJP-Work-0.9.0-macos-universal.zip` | ZIP application archive | 22,048,681 bytes | `d1c485af31bbf195ed07b7fcb66a7f086bed814d3a577ee5a535f3def696b585` | Same signed app bundle; **not notarised** |
| macOS Apple Silicon | `OJP-Work-0.9.0-macos-arm64.dmg` | DMG (`arm64`) | 13,135,776 bytes | `f119814fb3fc705408ea93a9b3ce72924cb3e0a8f6e37b7eedf224a791b30224` | Developer ID signed, hardened runtime, timestamp; **not notarised** |
| macOS Apple Silicon | `OJP-Work-0.9.0-macos-arm64.zip` | ZIP application archive | 11,520,635 bytes | `33e83b578671b73f9edb01cceec61801989fbdb835e54cc6a4cea0e848a4e827` | Same signed app bundle; **not notarised** |
| Linux ARM64 | `OJP-Work-0.9.0-linux-arm64.AppImage` | AppImage | 87,341,576 bytes | `7926de934721acd141419795c4fb542981ed6f5be1557ac2ba166c445ce3ee11` | OpenPGP signed/verified (`.asc`) |
| Linux ARM64 | `OJP-Work-0.9.0-linux-arm64.deb` | Debian/Ubuntu package | 10,877,646 bytes | `0b80681cb9c552575feb2c0b78f2fd5142c083ca63402b86161d117a2a213f48` | OpenPGP signed/verified (`.asc`) |
| Linux ARM64 | `OJP-Work-0.9.0-linux-arm64.rpm` | RPM package | 10,883,122 bytes | `2af4fe82fe65545cb4901c73d365543cce3b397fef6a4fa84884d2650fa60c53` | OpenPGP signed/verified (`.asc`) |
| Linux ARM64 | `OJP-Work-0.9.0-linux-arm64.tar.gz` | Portable archive | 10,587,322 bytes | `880e6abdb1f3fbdc953e60a061a535ab8910676adb885ed96e8376bd64fb6663` | OpenPGP signed/verified (`.asc`) |

**Not yet in this asset set:** Windows x64 installer/portable package (native Windows runner + Authenticode certificate pending; build script/CI prepared), Linux x86_64 packages (native x86_64 runner pending), dedicated Intel-only macOS package (covered by the Universal build), Apple notarisation tickets, live Stripe billing. Unsupported/unsigned builds must not be represented as signed.

## Metadata and verification files

- `BUILD-INFO.txt` / `BUILD-INFO-<label>.json|txt` — per-platform build, signing, notarisation and embedded-key record.
- `SHA256SUMS` — combined SHA-256 checksums for all 8 artefacts.
- `SHA256SUMS-linux.txt` + `.asc` — OpenPGP-signed Linux checksum manifest (also detached `.asc` per Linux artefact), verified with the pinned OJP release key (`ojp-release-signing-key.asc`, fingerprint `ECD39471972E02C97FA953C9795F4FCD02840395`). See `LINUX-SIGNING.md`.
- `update-manifest.json` + `.sig` — Ed25519-signed update manifest (`ojp-work-update-1`, public key embedded in the desktop builds) for the built platforms; public feed/update activation is pending launch approval.
- `CHANGELOG.md`, `LICENSE.md`, `THIRD_PARTY_NOTICES.md`, `README-<label>.txt`.

### Verify checksums and signatures

```bash
cd v0.9.0
shasum -a 256 -c SHA256SUMS            # macOS
sha256sum -c SHA256SUMS-linux.txt      # Linux
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
gpg --verify OJP-Work-0.9.0-linux-arm64.AppImage.asc OJP-Work-0.9.0-linux-arm64.AppImage
```

Check the public-key fingerprint matches `ECD3 9471 972E 02C9 7FA9  53C9 795F 4FCD 0284 0395` before trusting it. On the source repository, `python3 scripts/verify_release.py v0.9.0 --verify-gpg` also verifies update-manifest signature and all checksum coverage.

## Important caveats

- **macOS notarisation pending Apple credentials.** Both Universal and arm64 apps/DMGs are Developer ID signed with hardened runtime and timestamp (`codesign --verify` passed; Universal `lipo -info` = `x86_64 arm64`), but `spctl` reports `Unnotarized Developer ID`. Gatekeeper may warn/block on other Macs until notarised and stapled.
- **Windows and Linux x86_64 native verification pending.** Packaging/CI/smoke scripts are prepared; Windows x64 will be unsigned unless an authorised Authenticode certificate is supplied. Linux x86_64 will require native build and OJP OpenPGP signing via protected CI secrets.
- **Linux ARM64 candidate verified natively** in an Ubuntu 24.04 arm64 container: 84 Rust tests, 26 sidecar pytest, 46 licensing pytest passed; AppImage launched headlessly for 15s under Xvfb/dbus; OpenPGP signatures verified.
- **Live customer billing is not enabled by these artefacts.** Production licensing runs guarded Stripe test mode (`stripe_mode=test`, `live_payments_enabled=false`). The live Stripe catalogue and dedicated portal exist; dedicated live webhook endpoint `we_1Uq9UJBgd75dgB1CbrrR9keV` at `https://work-licensing.ojpapps.com/webhooks/stripe` is registered with 11 OJP Work events and its dedicated signing secret stored in Render secret env `OJP_WORK_PROD_LIVE_STRIPE_WEBHOOK_SECRET` (not active while test mode continues). Existing shared restricted live key was assessed as unsuitable for OJP Work runtime reuse (excessive account-wide write permissions/isolation); a separate least-privilege runtime key, approved live smoke test (`LIVE_SMOKE_TEST_PLAN.md`), legal review and final launch approval are required.
- **Legal policies are drafts.** Proposed terms/EULA/privacy/refund/support documents and the website pages are pending founder/legal review; not legally approved.
- **Browser demo is simulated** and not shipped as the desktop app. OJP Model v0.3.0-RC3 is experimental, macOS Apple Silicon only; Windows/Linux use local GGUF runners or configured cloud providers; no model weights bundled.
- **Visibility:** repository and release remain private; changing visibility, publishing downloads or announcing launch requires owner approval. Never commit API keys, Stripe secrets, signing keys or customer data here.

## Screenshots

Browser-demo screenshots of OJP Work 0.9.0 (simulated local data) are under [`screenshots/`](screenshots/): workspace, account, automations, models, permissions, documents and modes.
