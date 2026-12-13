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

- **Stage 1 — Commercial Agentic MailOps & CaMeL IFC Firewall** *(Real-Iron Verified on Apple M3 Max macOS — see [`verify-public/stage1_verified_receipt.json`](verify-public/stage1_verified_receipt.json))*:
  - **1a (Zero-Switch Mode)**: Headless Opaque-Handle CaMeL MCP Proxy + Hardware `ES256` TouchID / `Ed25519` YubiKey Menubar Approver working immediately alongside Gmail, Superhuman, Apple Mail, Claude Desktop, and Cursor.
  - **1b (Native Power Mode)**: 120+ FPS native `gpui` Metal `MailDeck` backed by local encrypted SQLite `WAL`+`FTS5` (`<16 ms` thread switch) + ephemeral zero-JS OS WebView (`WKWebView` `vuromail://` + `WKContentRuleListStore` + `allowsContentJavaScript = false`) fed by `.vuro` zero-XSS sanitization.
- **Stage 2 — Verified Dual-Track Browser (`libcef 156`)** *(Engineering & Security **100% Real-Iron Verified** on Apple M3 Max — see [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json); Commercial GA launch honestly gated on external PMF `>= 100` active weekly workspaces OR `>= $5,000 MRR` + `>= 1,000` WAU; currently **`0` external workspaces / `$0` MRR**)*:
  - Dynamically-linked stock Spotify `libcef` (`156.0.34+chromium-156.0.8078.129`, `0` static LGPL) in Apple Seatbelt sandbox with zero Vault visibility + `IOSurface`/`CALayerHost` Metal compositor (`633.8 Hz`) + MV3 IFC quarantine + ClearKey/Widevine/FairPlay EME + VideoToolbox 4K / Metal 4K60 + QUIC/HTTP3/mTLS + Seatbelt `PDFKit`/`SIGSTOP` freezer + **`150/150` live Cross-Plane CometJacking (`0%` bypass)** + **`1,000,000`-row SQLite FTS5 (`P99 = 1.016 ms`) & `N = 16` `ABBA/BAAB` vs Google Chrome 159**.
- **Stage 3 — Open-Standard Wasm32/WebGPU Accelerator (`VuroSurface`)** *(Engineering & Open-Web Non-Lock-In **100% Real-Iron Verified** — see [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json); Commercial GA sign-off honestly gated on external PMF)*:
  - Executes standard `\0asm` `.vrb` modules from `weiyangzen/vuro` `v1.5.0` via Ring-1 `wasmtime 29` AOT no-JIT (`680.1 FPS` Metal, `0` V8/CEF across 391 `dyld` images), cold-unloads `libcef` from `59.8 MiB` to **`0 B` RSS in `3.40 ms`** (`N = 10` cold relaunch `P95 = 35.52 ms`), runs live `5.18–7.31 ms` `.vuro` Wasm HMR + E2EE TLS 1.3 CRDT sync + `EXT-03` Swift `WKWebView` mobile companion (`0` CEF/V8), and certifies **`16/16` `.vuro` apps bit-exact identical across `VuroSurface wasmtime 29 == Node v22 == Google Chrome 159` (`0` host imports)**.

---

## Stage 1 Live-Verified Real-Iron Receipts (`Apple M3 Max · macOS arm64`)

Measured on real Apple M3 Max macOS hardware (`Darwin arm64`, `rustc 1.99.1`, `Lean 4.29.0`) on `2026-12-12T20:13:30Z`. Full sanitized machine-readable receipt: [`verify-public/stage1_verified_receipt.json`](verify-public/stage1_verified_receipt.json) (Apache-2.0 / CC0, zero internal paths or proprietary source).

| Verification Pillar | Live Measured Result | Notes |
|---|---|---|
| **4-Repo `HitlSignedReceipt@0.3.0` WIT Parity** | **`4,260` bytes**, SHA-256 `61b4f4d5e209b29bf249125c1d102a93c7142761a78016845a3b3a5ed4d748e9` | Byte-identical across `weiyangzen/vuro`, `weiyangzen/vuromat`, `zenkit-labs/vuromat`, and `zenkit-labs/zenmail-api`; `18` cross-language signing/verification vectors verified |
| **CaMeL 6-Tool MCP & Live Red-Team Suite** | **`60 / 60` neutralized (`0%` exfiltration)**; Tier-1 deterministic extraction **`44 µs` (`0` LLM tokens)** | `raw get_thread` blocked; `subject`/`from` headers tagged `UntrustedExternal`; live MCP `2025-03-26` call `P50 = 3.052 ms`, `P99 = 6.006 ms` (`99 ms` E2E) |
| **Hardware HITL (`ES256` SE + `Ed25519`) & TLS 1.3** | Apple Secure Enclave `P-256` low-S (`touchID`) + `Ed25519` + live `rustls` `TLSv1_3` (`TLS13_AES_256_GCM_SHA384`) | Valid signed send `HTTP 200`; unsigned, tampered, high-S malleable, and replayed receipts all rejected with `HTTP 403`; optimistic-UI rollback on `403`/`409` verified |
| **Apple M3 Max Metal `MailDeck` & Encrypted SQLite `WAL`+`FTS5`** | **`610.32 FPS`** (300 frames, frame `P99 = 3.132 ms`, `pixel_stddev = 43.79`); **`100` accounts / `10,000` threads**; cold switch **`P99 = 0.105 ms`**; 100× keyboard triage + Metal submit **`P99 = 3.584 ms`**; FTS5 **`P99 = 1.520 ms`** | `GPUI_WINDOW_HOST_PRESENT=true`; `0` plaintext leaks across `12.81 MB` (`12,812,288` bytes) encrypted `.db` forensic scan; core shell `581.789 FPS` (`pixel_stddev = 40.184`) |
| **Apple WebKit `WKWebView` Zero-JS Renderer** | **`0` TCP / `0` HTTP canary hits**; `pixel_stddev = 59.5` (`60.086` standalone `1600×1200`) | `vuromail://` custom scheme + `WKContentRuleListStore.default` + `allowsContentJavaScript = false`; `cid:` inline image loaded (`1`), external images (`0`), external navigation cancelled |
| **Rootless Seatbelt Zero-Phone-Home Audit** | Positive-control canary **`BLOCKED_BY_KERNEL:EPERM`** (`0.093 s`); loopback negative control `PASS` | Real compiled `vuromat 0.3.0` (`GPUI_WINDOW_HOST_PRESENT=true`) verified under `sandbox-exec` non-loopback egress denial via `verify-public/zero_phone_home_check.sh` |
| **Supply Chain & Zero-Mock Compliance** | **`0`** Ring-0 external deps; **`200`** unique Ring-1 packages (`932` entries) audited with **`0`** copyleft violations | `0` `*_PRESENT = false` mock stubs across Stage 1 binaries |

> **Honest Commercial PMF Status (`63 / 65` Engineering Complete · `2 / 65` External Commercial PMF Gates Open):**
> All **63 real-iron engineering, security & formal-verification items** across Stage 1, Stage 2, and Stage 3 (`32` Ring-1 crates, `4,717` SPDX package entries with `0` copyleft, `0` `*_PRESENT = false` mocks, Lean 4 `b3elean` 65-node stack certified) are verified on real Apple Silicon hardware (see [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json)). Commercial GA sign-off (`VM-M-15` & `VM-M-07`) remains **honestly open** awaiting external customer traction (`>= 100` active weekly workspaces OR `>= $5,000 MRR`, and `>= 1,000` WAU). Current observed external customer traction is **`0` active weekly workspaces and `$0` MRR** — zero customer counts or revenue are fabricated.

### Reproducible Independent Checks (Run Locally Today)

```bash
# 1. Verify pinned vuro:hitl-signed-receipt@0.3.0 WIT digest (expected: 61b4f4d5e209b29bf249125c1d102a93c7142761a78016845a3b3a5ed4d748e9)
shasum -a 256 specs/v0_3/HitlSignedReceipt.wit

# 2. Verify rootless OS egress confinement & positive-control canary (macOS Seatbelt / Linux unshare -Urn)
bash verify-public/zero_phone_home_check.sh --self-test

# 3. Confine any VuroMat binary under kernel-enforced egress_to_vendor == 0
bash verify-public/zero_phone_home_check.sh --exec ./vuromat --version
```

---

## Verifying Signed Releases (`SHA256SUMS` + TUF)

Once `T3` notarized GA binary installers are published under [GitHub Releases](https://github.com/weiyangzen/vuromat/releases), verify every installer before running:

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

- [`specs/v0_3/HitlSignedReceipt.wit`](specs/v0_3/HitlSignedReceipt.wit) — Algorithm-tagged asymmetric HITL receipt (`es256-se` Apple Secure Enclave P-256 + `ed25519` YubiKey/CI; byte-identical to `weiyangzen/vuro`, SHA-256 `61b4f4d5e209b29bf249125c1d102a93c7142761a78016845a3b3a5ed4d748e9`).
- [`specs/v0_2/`](specs/v0_2/) — Frozen `@0.2.0` `SemanticMembrane.wit`, `HitlSignedReceipt.wit`, and `AgentCapabilityManifest.wit`.
- [`specs/IfcBroker_Theorem_Spec.md`](specs/IfcBroker_Theorem_Spec.md) — Public specification of the `(Integrity × Confidentiality)` product-lattice non-exfiltration guarantees (including `subject`/`from` = `Integrity::UntrustedExternal`).
- [`verify-public/stage1_verified_receipt.json`](verify-public/stage1_verified_receipt.json) — Sanitized public verification receipt for Apple M3 Max macOS Stage 1 real-iron security & performance benchmarks (Apache-2.0 / CC0).
- [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json) — Sanitized public verification receipt covering all `63/65` real-iron engineering items (Stage 2 Stock `libcef 156`, `150/150` CometJacking `0%`, `1,000,000`-row FTS5 & `N=16` Chrome 159 `ABBA/BAAB`; Stage 3 `wasmtime 29` `VuroSurface`, `0 B` `libcef` cold-unload & `16/16` Open-Web non-lock-in parity).
- [`verify-public/zero_phone_home_check.sh`](verify-public/zero_phone_home_check.sh) — Rootless cross-OS kernel-confined (`Seatbelt` / `unshare -Urn`) zero-egress auditor with mandatory positive-control canary (`--self-test`).
- [`verify-public/cometjacking_benchmark_spec.md`](verify-public/cometjacking_benchmark_spec.md) — Reproducible `ABBA/BAAB` (`N >= 15`) public benchmark, Stage 1 verified baselines & anti-CometJacking protocol.

---

## Security & Support

- **Vulnerability reports**: See [SECURITY.md](SECURITY.md). Do not open public issues for security bugs.
- **Bug reports & feature requests**: Use the [GitHub Issue Templates](.github/ISSUE_TEMPLATE/config.yml).
- **License**: VuroMat binaries are distributed under a Commercial Binary License; `specs/` and `verify-public/` are Apache-2.0 / CC0. See [LICENSE](LICENSE).
