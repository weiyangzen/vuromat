# VuroMat — Public Release-Only Repository

> ### **Verify Upfront, Run Optimally.**
> Built on **[Vuro](https://vurolang.com)** (`Vuro` Language + `VuroCore` Engine)

> **Release Distribution Notice (`v3.3`)**
> This repository (`weiyangzen/vuromat`) is the **public release-only repository** for **VuroMat** (Verified Agentic MailOps, CaMeL IFC Firewall & Dual-Track Browser).
> Active closed-source commercial development lives privately at `zenkit-labs/vuromat`.
> **No proprietary source code is hosted here.** This repository publishes signed/notarized binary release metadata, cryptographic verification instructions (`SHA256SUMS` + Ed25519 TUF), security advisories, Apache-2.0/CC0 open protocol WIT IDLs (`@0.2.0` & `@0.3.0`), public formal theorem specs, and rootless canary-verified public security/performance harnesses.

[简体中文](README.zh-CN.md)

---

## Architecture & Open/Closed Boundary (`D2=A`, `D3=A`, `D4=A`)

VuroMat follows a strictly decoupled **4-repository Open-Core architecture** with **zero closed-browser lock-in** for the open-source language:

| Layer | Repository | Visibility & License | Scope |
|---|---|---|---|
| **Open-Source Language & Engine** | [`weiyangzen/vuro`](https://github.com/weiyangzen/vuro) | **Public** · Apache-2.0 (`0` copyleft) | 100% standalone `Vuro` zero-GC static language (`Wasm32`, `WGSL`, ISO C11/zero-`node-gyp` N-API, general PTX), Lean 4 TCB + opt-in Alive2-style `--verify-ir` (`20/20` mutation-gated), `VuroHostABI v2`, OS sandbox, and open WIT IDLs (`@0.2.0` & `@0.3.0`). Runs natively on Chrome/Safari/Firefox/Node/Bun/Linux without requiring VuroMat. |
| **Closed-Source Client & Firewall** | `zenkit-labs/vuromat` | **Private** · Commercial | **Stage 1**: Zero-Switch Headless CaMeL Opaque-Handle MCP Firewall + Hardware `ES256`/`Ed25519` TouchID Menubar Approver + Native 120Hz `gpui` & zero-JS OS WebView `MailDeck` (local SQLite/FTS5 `<16 ms` cache). **Stage 2** *(PMF-gated)*: Dynamically-linked stock `libcef` Dual-Track Browser. **Stage 3**: Open-standard `wasmtime` Wasm32/WebGPU accelerator (`0 MB` `libcef` cold-unload). |
| **Closed-Source Mail Service** | `zenkit-labs/zenmail-api` | **Private** · Commercial | Production Unified Mail Engine (Node.js/TS + PostgreSQL 17 + Redis 8 embedding real `.vuro`-compiled `.node` RFC 5322/MIME & zero-XSS HTML sanitizer modules, Flat unlimited mailboxes, managed CASA Tier-2 OAuth umbrella, ColdSire deliverability, CaMeL 6-tool OAuth 2.1 MCP & server-side `HitlSignedReceipt@0.3.0` verification). |
| **Public Releases** *(this repo)* | [`weiyangzen/vuromat`](https://github.com/weiyangzen/vuromat) | **Public** · Commercial Binary + Apache-2.0 (`specs/`, `verify-public/`) | Signed binary releases, TUF verification, `SECURITY.md`, issue tracker, open WIT schemas, public `IfcBroker` theorem spec, and canary-verified audit scripts. |

---

## Phased Delivery Roadmap (`Stage 1 -> Stage 2 -> Stage 3`)

- **Stage 1 — Commercial Agentic MailOps & CaMeL IFC Firewall**:
  - **1a (Zero-Switch Mode)**: Headless Opaque-Handle CaMeL MCP Proxy + Hardware `ES256` TouchID / `Ed25519` YubiKey Menubar Approver working immediately alongside Gmail, Superhuman, Apple Mail, Claude Desktop, and Cursor.
  - **1b (Native Power Mode)**: 120 FPS native `gpui` `MailDeck` backed by local encrypted SQLite/FTS5 (`<16 ms` thread switch) + ephemeral zero-JS OS WebView (`WKWebView` `vuromail://` + `WKContentRuleListStore` + `allowsContentJavaScript = false`) fed by `.vuro` zero-XSS sanitization.
- **Stage 2 — Verified Dual-Track Browser** *(unlocked after Stage 1 PMF `>= 100` active weekly workspaces or `>= $5,000 MRR`)*:
  - Dynamically-linked stock `libcef` (`CompatPane`) in OS sandbox with zero Vault visibility + Airspace compositor + 48h CVE patch SLA.
- **Stage 3 — Open-Standard Wasm32/WebGPU Accelerator** *(unlocked after Stage 2 `>= 1,000` WAU)*:
  - Executes standard `\0asm` `.vrb` modules via `wasmtime` AOT no-JIT and cold-unloads `libcef` to `0 MB` RSS in pure-Wasm workspaces — every app continues running identically on Chrome/Safari/Firefox.

---

## Verifying Signed Releases (`SHA256SUMS` + TUF)

Once `T3` real-host binary releases are published under [GitHub Releases](https://github.com/weiyangzen/vuromat/releases), verify every installer before running:

```bash
# 1. Verify SHA-256 digest against the signed SHA256SUMS manifest
shasum -a 256 -c SHA256SUMS --ignore-missing

# 2. Verify Ed25519 / TUF release signature (public key published with first Stage 1 GA release)
# openssl pkeyutl -verify -pubin -inkey vuromat-release-ed25519.pub -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig

# 3. On macOS, verify Apple Developer ID signature & notarization ticket
spctl -a -vvv -t install VuroMat-*.dmg
```

---

## Open Protocol Contracts (`specs/`) & Public Verification (`verify-public/`)

Published under **Apache-2.0 / CC0** for independent auditability:

- [`specs/v0_3/HitlSignedReceipt.wit`](specs/v0_3/HitlSignedReceipt.wit) — Algorithm-tagged asymmetric HITL receipt (`es256-se` Apple Secure Enclave P-256 + `ed25519` YubiKey/CI; byte-identical to `weiyangzen/vuro`).
- [`specs/v0_2/`](specs/v0_2/) — Frozen `@0.2.0` `SemanticMembrane.wit`, `HitlSignedReceipt.wit`, and `AgentCapabilityManifest.wit`.
- [`specs/IfcBroker_Theorem_Spec.md`](specs/IfcBroker_Theorem_Spec.md) — Public specification of the `(Integrity × Confidentiality)` product-lattice non-exfiltration guarantees (including `subject`/`from` = `Integrity::UntrustedExternal`).
- [`verify-public/zero_phone_home_check.sh`](verify-public/zero_phone_home_check.sh) — Rootless cross-OS kernel-confined (`Seatbelt` / `unshare -Urn`) zero-egress auditor with mandatory positive-control canary (`--self-test`).
- [`verify-public/cometjacking_benchmark_spec.md`](verify-public/cometjacking_benchmark_spec.md) — Reproducible `ABBA/BAAB` (`N >= 15`) public benchmark & anti-CometJacking protocol.

---

## Security & Support

- **Vulnerability reports**: See [SECURITY.md](SECURITY.md). Do not open public issues for security bugs.
- **Bug reports & feature requests**: Use the [GitHub Issue Templates](.github/ISSUE_TEMPLATE/config.yml).
- **License**: VuroMat binaries are distributed under a Commercial Binary License; `specs/` and `verify-public/` are Apache-2.0 / CC0. See [LICENSE](LICENSE).
