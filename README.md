# VuroMat — Public Release-Only Repository

> ### **Verify Upfront, Run Optimally.**
> Built on **[Vuro](https://vurolang.com)** (`Vuro` Language + `VuroCore` Engine)

> **Release Distribution Notice**
> This repository (`weiyangzen/vuromat`) is the **public release-only repository** for **VuroMat** (Virtual Matrix — Dual-Plane Agentic Browser & Verified Workspace).
> Active closed-source commercial development lives privately at `zenkit-labs/vuromat`.
> **No proprietary source code is hosted here.** This repository publishes signed/notarized binary release metadata, cryptographic verification instructions (`SHA256SUMS` + Ed25519 TUF), security advisories, issue templates, Apache-2.0/CC0 open protocol WIT IDLs, and reproducible public security/performance verification harnesses.

[简体中文](README.zh-CN.md)

---

## Architecture & Open/Closed Boundary

VuroMat is built on a strictly decoupled **4-repository architecture**:

| Layer | Repository | Visibility & License | Scope |
|---|---|---|---|
| **Open-Source Engine** | [`weiyangzen/vuro`](https://github.com/weiyangzen/vuro) | **Public** · Apache-2.0 (`0` copyleft) | `Vuro` zero-GC static language, `VuroCore` C11/Wasm32/MLIR/GPU engine (102 Lean 4 theorems, 0 `sorry`), `VuroHostABI v2`, OS sandbox substrate, streaming SIMD kernels, and open protocol WIT IDLs |
| **Closed-Source Browser** | `zenkit-labs/vuromat` | **Private** · Commercial | Dual-Plane Virtual Matrix Browser (`VuroSurface` + Quarantined `CompatPane`), Lean 4 IFC Broker + CaMeL Dual-LLM Anti-CometJacking Kernel, Apache-2.0 `gpui`/Vello 120Hz shell, OS-sandboxed Agent Swarm, and 120Hz GPUI MailDeck |
| **Closed-Source Mail Service** | `zenkit-labs/zenmail-api` | **Private** · Commercial | Unified Mail Engine & Service (Native Rust + `VuroCore` IMAP/Gmail/Graph/JMAP sync, `< 3 ms` 1M-email encrypted local `SoaStore`/FTS5/Vector search, licensed MTA deliverability, OAuth 2.1 MCP) consumed strictly via `ZenMail Client SPI v2` |
| **Public Releases** *(this repo)* | [`weiyangzen/vuromat`](https://github.com/weiyangzen/vuromat) | **Public** · Commercial Binary + Apache-2.0 (`specs/`, `verify-public/`) | Signed binary releases, TUF verification, `SECURITY.md`, issue tracker, open WIT schemas, and public benchmark harnesses |

---

## Key Capabilities (Commercial Binary Releases)

- **Dual-Plane Virtual Matrix**:
  - **Plane A (`VuroSurface`)**: 120 FPS native GPU panels powered by Apache-2.0 `gpui`/Vello + `.vuro -> Wasm32/WebGPU` with zero V8 overhead.
  - **Plane B (`CompatPane`)**: Out-of-process, OS-sandboxed legacy web compatibility pane (`Seatbelt` / `seccomp-bpf + Landlock` / `AppContainer`) with zero visibility into OS-Keychain credentials or mail tokens and a **48-hour CVE patch SLA**.
- **Anti-CometJacking Trust Architecture**:
  - **CaMeL Dual-LLM Context Partitioning**: Untrusted web DOM and inbound emails are read strictly by a zero-tool, zero-egress Quarantined Reader LLM (optionally local via MLX/vLLM/GGUF) before structured schemas reach the Privileged Planner.
  - **Per-Turn Egress Firewall**: Blocks URL/DNS/Markdown-image/navigation exfiltration derived from tainted content.
  - **Hardware-Signed HITL**: External actions (sending email, wiring funds, deleting data) require a cryptographic `HitlSignedReceipt` (`payload_sha256` + TouchID / Passkey / YubiKey).
- **Decoupled Local-First MailDeck**: Connects to `ZenMail` over `ZenMail Client SPI v2` + OAuth 2.1 MCP and renders untrusted HTML email bodies inside an ephemeral zero-JS, zero-network OS-sandboxed reader pane.
- **Zero-Phone-Home Offline Licensing**: Flat Ed25519 offline license keys (`egress_to_vendor == 0` in offline mode), SAML/OIDC/SCIM enterprise seat control, and 1-click full export.

---

## Verifying Signed Releases (`SHA256SUMS` + TUF)

Once binary releases are published under [GitHub Releases](https://github.com/weiyangzen/vuromat/releases), verify every installer before running:

```bash
# 1. Verify SHA-256 digest against the signed SHA256SUMS manifest
shasum -a 256 -c SHA256SUMS --ignore-missing

# 2. Verify Ed25519 / TUF release signature (public key published with first GA release)
# openssl pkeyutl -verify -pubin -inkey vuromat-release-ed25519.pub -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig

# 3. On macOS, verify Apple Developer ID signature & notarization ticket
spctl -a -vvv -t install VuroMat-*.dmg
```

---

## Open Protocol Contracts (`specs/`) & Public Verification (`verify-public/`)

To keep the ecosystem interoperable and independently auditable, VuroMat publishes its open wire interfaces and public test harnesses under **Apache-2.0 / CC0**:

- [`specs/SemanticMembrane.wit`](specs/SemanticMembrane.wit) — Out-of-process DOM/AXTree semantic diff & deterministic action-coordinate schema (mirrors `weiyangzen/vuro` `PLT-018`).
- [`specs/HitlSignedReceipt.wit`](specs/HitlSignedReceipt.wit) — Cryptographic hardware-signed Human-in-the-Loop receipt schema.
- [`specs/AgentCapabilityManifest.wit`](specs/AgentCapabilityManifest.wit) — Capability-attenuated agent permission manifest schema.
- [`verify-public/zero_phone_home_check.sh`](verify-public/zero_phone_home_check.sh) — Reproducible script to verify `egress_to_vendor == 0` during offline operation.
- [`verify-public/cometjacking_benchmark_spec.md`](verify-public/cometjacking_benchmark_spec.md) — Public `ABBA/BAAB` (`N=7`) methodology for head-to-head benchmarks against Chrome + Gmail + Perplexity Comet.

---

## Security & Support

- **Vulnerability reports**: See [SECURITY.md](SECURITY.md). Do not open public issues for security bugs.
- **Bug reports & feature requests**: Use the [GitHub Issue Templates](.github/ISSUE_TEMPLATE/config.yml).
- **License**: VuroMat binaries are distributed under a Commercial Binary License; `specs/` and `verify-public/` are Apache-2.0 / CC0. See [LICENSE](LICENSE).
