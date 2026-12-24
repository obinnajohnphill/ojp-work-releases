OJP Work 0.9.0 — linux-x86_64
Built by OJP Applications Ltd on native Linux.

Files:
  OJP-Work-0.9.0-linux-x86_64.AppImage
  OJP-Work-0.9.0-linux-x86_64.deb
  OJP-Work-0.9.0-linux-x86_64.rpm
  OJP-Work-0.9.0-linux-x86_64.tar.gz
  SHA256SUMS                      SHA-256 checksums (all artefacts)
  BUILD-INFO.txt                 Build and dependency summary

Install:
  AppImage: chmod +x OJP-Work-0.9.0-linux-x86_64.AppImage && ./OJP-Work-0.9.0-linux-x86_64.AppImage
  Debian/Ubuntu: sudo apt install ./OJP-Work-0.9.0-linux-x86_64.deb
  Fedora/RHEL:   sudo dnf install ./OJP-Work-0.9.0-linux-x86_64.rpm
  Portable:      tar -xzf OJP-Work-0.9.0-linux-x86_64.tar.gz && ./OJP-Work-0.9.0-linux-x86_64/ojp-work

Runtime requirements:
  WebKitGTK 4.1 and GTK 3, libsecret-tools for Secret Service credential
  storage (provider API keys are never stored in plaintext). Python 3.10+ with
  sidecar/requirements.txt is optional for document generation and the
  experimental OJP Model sidecar (MLX requires macOS Apple Silicon; Windows and
  Linux use Ollama/LM Studio or other GGUF runners).

Verification:
  sha256sum -c SHA256SUMS
  When signed, verify SHA256SUMS-linux.txt(.asc) and each .asc with
  LINUX-SIGNING.md and ojp-release-signing-key.asc.

Signed release: verify SHA256SUMS-linux.txt.asc and each detached .asc with
scripts/verify-linux-release.sh and keys/ojp-release-signing-key.asc.
