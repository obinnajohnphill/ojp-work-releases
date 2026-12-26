# Third-Party Notices

OJP Work is proprietary software from OJP Applications Ltd. It uses open-source dependencies under their respective licences. This document summarises the main dependency families for version 0.11.0. This notice accompanies the public 0.11.0 release. Complete licence texts are available in package metadata and lockfiles; independent legal review of third-party notices remains advisable.

## Desktop runtime and Rust crates

| Crate | Version family | Licence (upstream) | Use |
| --- | --- | --- | --- |
| tauri | 2.12.7 | MIT / Apache-2.0 | Desktop shell |
| tauri-build | 2.7.6 | MIT / Apache-2.0 | Build script |
| tauri-plugin-dialog | 2.8.4 | MIT / Apache-2.0 | File picker dialogs |
| tauri-plugin-fs | 2.7.1 | MIT / Apache-2.0 | Transitive pin |
| tauri-plugin-opener | 2.7.3 | MIT / Apache-2.0 | Open external links/checkout |
| serde / serde_json | 1.x | MIT / Apache-2.0 | Serialisation |
| tokio / tokio-util | 1.x / 0.7 | MIT | Async runtime and cancellation |
| futures-util | 0.3 | MIT / Apache-2.0 | Async streams |
| reqwest | 0.12 | MIT / Apache-2.0 | HTTP client with rustls |
| rusqlite | 0.32 | MIT | SQLite bindings (bundled SQLite is public domain) |
| uuid, chrono | 1.x / 0.4 | MIT / Apache-2.0 | Identifiers and timestamps |
| sha2, hex, base64 | current | MIT / Apache-2.0 | Hashing and encoding |
| ed25519-dalek | 2.1 | BSD-3-Clause | Licence token verification |
| rand | 0.8 | MIT / Apache-2.0 | Random identifiers |
| regex, walkdir, similar, parking_lot, async-trait, url, libc, thiserror | current | MIT / Apache-2.0 (varies per crate) | Utilities |

## Front-end packages

| Package | Licence (upstream) | Use |
| --- | --- | --- |
| react, react-dom | MIT | UI runtime |
| zustand | MIT | State store |
| vite, @vitejs/plugin-react | MIT | Build tooling |
| typescript | Apache-2.0 | Type system |
| tailwindcss, @tailwindcss/vite | MIT | Utility styling |
| vitest, @testing-library/react, jest-dom, user-event, jsdom | MIT | Tests |
| eslint, @eslint/js, typescript-eslint, eslint-plugin-react-hooks, globals | MIT | Linting |
| @playwright/test | Apache-2.0 | End-to-end tests |
| react-markdown, remark-gfm, remark-math, rehype-katex, rehype-highlight, katex, highlight.js | MIT / BSD-style (KaTeX MIT; highlight.js BSD-3-Clause) | Markdown, maths, code highlighting |
| lucide-react | ISC | Icons |
| @fontsource/sora, @fontsource-variable/inter, @fontsource-variable/jetbrains-mono | SIL Open Font License 1.1 | Bundled fonts |
| @tauri-apps/api, @tauri-apps/plugin-dialog, @tauri-apps/plugin-opener, @tauri-apps/cli | MIT / Apache-2.0 | Tauri JavaScript/CLI packages |

## Python packages

| Package | Licence (upstream) | Use |
| --- | --- | --- |
| fastapi, pydantic, uvicorn | MIT / BSD-3-Clause | Licensing API and OJP Model sidecar |
| httpx | BSD-3-Clause | Test client transport and HTTP utilities |
| stripe (Python SDK) | MIT | Server-side Stripe Checkout, Customer Portal, invoices and webhook signature verification |
| cryptography | Apache-2.0 / BSD-3-Clause | Ed25519 signing in licensing service |
| python-docx, openpyxl | MIT | Document generation |
| PDF and PPTX creation | Standard-library writer in `sidecar/document_tool.py`; generated with no Pillow/ReportLab/python-pptx dependency | PDF and PowerPoint generation |
| pypdf | BSD-3-Clause | PDF inspection |
| pytest | MIT | Tests only |

## Platform runtime components

OJP Work uses the operating system's webview and credential store instead of bundling a browser engine or plaintext key file: macOS WebKit/Keychain; Windows Microsoft Edge WebView2 Runtime and Windows DPAPI; Linux WebKitGTK 4.1, GTK 3 and Secret Service via `libsecret-tools`. These platform components are governed by their own licences and terms and are not redistributed except for the optional WebView2 bootstrapper in the Windows NSIS installer. The update manifest verifier uses the existing Rust `ed25519-dalek`, `sha2`, `base64`, `reqwest` and `futures-util` dependencies listed above.

## Model assets

OJP Model v0.3.1 and its foundation weights, GGUF quantisations, adapters, datasets and cross-platform llama.cpp runtimes are separate experimental artefacts published in their own repositories under their own licences; the preserved RC3 MLX adapter path remains macOS Apple Silicon only. No foundation model weights are stored in this repository; the CLI downloads authorised GGUF checkpoints on demand. Users are responsible for complying with the foundation model, dataset and runtime licences when using OJP Model.

## Branding

OJP Work, OJP Applications and associated logos and icons are the property of OJP Applications Ltd. Third-party names (Stripe, OpenAI, Anthropic, Google Gemini, DeepSeek, OpenRouter, Ollama, LM Studio, Apple, Model Context Protocol, Qt/other marks where referenced) are trademarks of their respective owners and are used only for identification.

## Full licence texts

Before public binary distribution, generate a complete notices file from `pnpm licenses list`, `cargo metadata`/`cargo-about`, and installed Python package metadata, and have it reviewed. This summary is not legal advice.
