# Linux release signing and verification

OJP Applications Ltd signs its Linux desktop releases with the same dedicated
OpenPGP release-signing key used for OJP IDE and OJP AI Platform. This document
explains how to verify an OJP Work Linux download, how releases are signed, and
how the key is rotated, revoked and recovered.

Windows and macOS artefacts are not signed by this key. macOS builds are
Developer ID signed (and notarised by Apple once notary credentials are
configured and the release is approved); Windows builds are Authenticode signed
when an authorised certificate is configured, otherwise staged as unsigned and
labelled. Linux AppImage, `.deb`, `.rpm` and `.tar.gz` artefacts receive detached
OpenPGP signatures and a signed checksum manifest.

## Signing key

| Field | Value |
| --- | --- |
| User ID | `OJP Applications Ltd Release Signing <release@ojpapps.com>` |
| Primary fingerprint | `ECD39471972E02C97FA953C9795F4FCD02840395` |
| Primary key | Ed25519, certify only, expires 2029-12-19, kept offline |
| Signing subkey | Ed25519, sign only, fingerprint `834AA1BA4955DEAB3499F6EE874F450DCC95DF48`, expires 2027-12-20 |
| Digest | SHA-512 |
| Signature format | Detached, ASCII-armoured OpenPGP (`.asc`) |

The public key is committed at `keys/ojp-release-signing-key.asc`, published
with every signed Linux OJP Work release as `ojp-release-signing-key.asc`, and
linked from <https://ojpapps.com/ojp-work/>. It is self-signed; trust is anchored
in the published fingerprint over HTTPS.

## Published assets

For each Linux distribution format produced (`.AppImage`, `.deb`, `.rpm` and the
portable `.tar.gz`) the staged release includes:

- `<artefact>.asc` — detached OpenPGP signature of the original artefact;
- `SHA256SUMS-linux.txt` — SHA-256 checksums of all Linux artefacts;
- `SHA256SUMS-linux.txt.asc` — detached OpenPGP signature of the manifest;
- `ojp-release-signing-key.asc` — the public signing key;
- `LINUX-SIGNING.md` — this document.

The original application artefacts are **not modified** for detached signing.
Their bytes, SHA-256 checksums and download URLs remain identical to the unsigned
build. `SHA256SUMS` (unsigned) is also written for simple cross-platform checks;
prefer the signed `SHA256SUMS-linux.txt` when present.

## Verify a Linux download

Run these commands in the directory containing the downloaded artefacts and
verification files. Replace the example base URL with the OJP Work release URL:

```bash
base=https://github.com/obinnajohnphill/ojp-work-releases/releases/download/v0.9.0
curl -fLO "$base/ojp-release-signing-key.asc"
curl -fLO "$base/SHA256SUMS-linux.txt"
curl -fLO "$base/SHA256SUMS-linux.txt.asc"

gpg --show-keys --with-fingerprint ojp-release-signing-key.asc
# Expected primary fingerprint:
#   ECD3 9471 972E 02C9 7FA9  53C9 795F 4FCD 0284 0395

export GNUPGHOME="$(mktemp -d)"
chmod 700 "$GNUPGHOME"
gpg --import ojp-release-signing-key.asc
gpg --verify SHA256SUMS-linux.txt.asc SHA256SUMS-linux.txt
sha256sum -c SHA256SUMS-linux.txt

# Verify the detached signature of each Linux file you downloaded, for example:
gpg --verify OJP-Work-0.9.0-linux-x86_64.AppImage.asc OJP-Work-0.9.0-linux-x86_64.AppImage
```

Every command must report a good signature from `OJP Applications Ltd Release
Signing <release@ojpapps.com>` and every file in `SHA256SUMS-linux.txt` must
report `OK`. If you downloaded only one Linux file, `sha256sum -c` reports the
other listed files as missing; the file you downloaded must still report `OK`.
If a signature is missing, reports a different key, or the checksum of a
downloaded file fails, do not install the file.

The same commands work for OJP IDE and OJP AI Platform using their release URLs
and artefact names, for example `OJP-IDE-1.2.3-x86_64.AppImage`.

## How signing works in the pipeline

- `scripts/sign-linux-release.sh <release-dir>` selects only Linux artefact
  extensions (`.AppImage`, `.deb`, `.rpm`, `.tar.gz`), creates a detached `.asc`
  signature for each, writes and signs `SHA256SUMS-linux.txt`, copies the pinned
  public key, and then runs the verification script. It fails if any signature
  or checksum cannot be verified.
- `scripts/verify-linux-release.sh <release-dir> [public-key]` imports the
  pinned public key into an ephemeral keyring, verifies the manifest signature
  and checksums, and requires a valid detached signature for every Linux
  artefact.
- Signing runs only in Linux build jobs, in the protected GitHub Actions
  environment `linux-release-signing`. The private key is imported into an
  ephemeral GnuPG home (`mktemp -d /tmp/...`) and deleted when the step exits.
  It is never written into the repository, build output, artefacts or logs.
- The committed public key is pinned. The signing script refuses to sign if the
  private key does not match `keys/ojp-release-signing-key.asc`.
- The release publish job runs `verify-linux-release.sh` over the downloaded
  Linux artefacts and `scripts/verify_release.py` over the whole staged release
  before publishing. A failed signature or checksum stops publication.
- `scripts/package_linux.sh` signs automatically when `OJP_SIGNING_KEY` or
  `OJP_SIGNING_KEY_FILE` and `OJP_SIGNING_PASSPHRASE` are present; otherwise it
  stages an unsigned Linux build labelled as such (never claims signed status).

### GitHub Actions configuration

Environment: `linux-release-signing` (created 24 Dec 2026; restricted to `main` branch and `v*` tags). The release workflow `linux`/`linux-arm64` jobs and manual `linux-package` CI job use this environment; `publish` uses protected `commercial-release` with the same signing secrets plus update signing key and release token.

| Secret | Contents |
| --- | --- |
| `OJP_LINUX_SIGNING_KEY` | ASCII-armoured **signing subkey** export (`gpg --export-secret-subkeys`). Does not contain the primary secret key. |
| `OJP_LINUX_SIGNING_PASSPHRASE` | Passphrase protecting the signing subkey. |

The full secret key, primary key passphrase backup and revocation certificate
are held offline in the OJP release key custodian's password manager and must
be backed up to offline encrypted media. They must never be committed, pasted
into issues or stored in CI. The GitHub token used to publish releases does not
need access to the signing key material.

## Key rotation, expiry, revocation and recovery

- **Expiry.** The primary key expires on 2029-12-19 and the signing subkey on
  2027-12-20. Rotate the subkey at least 30 days before expiry. The primary
  fingerprint and published trust anchor stay the same.
- **Rotating the signing subkey.** With the offline primary key available:
  `gpg --quick-add-key <primary-fingerprint> ed25519 sign 1y`, export the public
  key (`gpg --armor --export <primary-fingerprint>`) and replace
  `keys/ojp-release-signing-key.asc` in the repositories and on the website,
  publish the updated public key in the next release, export the new subkey-only
  secret (`gpg --armor --export-secret-subkeys <primary-fingerprint>`), update
  `OJP_LINUX_SIGNING_KEY` and `OJP_LINUX_SIGNING_PASSPHRASE` in the
  `linux-release-signing` environment, and sign a test release to confirm
  verification with the published key.
- **Rotating the primary key.** Generate a new primary key and signing subkey,
  publish the new public key and fingerprint on the website and in the
  repositories, update the CI secrets, and announce the change in release notes.
  Retain the old public key for verifying historical releases.
- **Revocation.** Import the escrowed revocation certificate
  (`gpg --import revocation-certificate.rev`) and publish the revoked public key
  immediately, followed by a revocation notice in the public release repository
  and on the website. Rotate to a new key and re-sign any affected release. Keep
  historical signatures available so users can see they were revoked.
- **Recovery.** If the CI secret is lost, restore the offline backup from the
  custodian's encrypted password manager, re-export the subkeys, and reset the
  environment secrets. If the local keyring is lost, import that backup into a
  clean `GNUPGHOME`. If the passphrase is lost, the key cannot be used; revoke it
  and rotate.
- **Compromise.** If the signing subkey or its passphrase is suspected to be
  compromised, revoke the subkey immediately (the primary key remains valid),
  publish the updated public key, rotate to a new subkey, and re-sign the latest
  release. If the primary key is compromised, revoke the whole key as above.

## Scope limits

- These are detached OpenPGP signatures. Published `.deb` and `.rpm` files are
  intentionally not re-packaged or re-signed in place, because doing so would
  change their bytes, checksums, download URLs and existing update metadata.
- Native repository signing (`apt`/`dnf` repository metadata) is not used
  because OJP distributes standalone packages from GitHub releases rather than
  package repositories.
- Signing attests provenance and integrity of the artefact bytes; it does not
  replace operating-system sandboxing or the application's own licence
  activation and signed update verification.
