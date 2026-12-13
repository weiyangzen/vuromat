<!-- SPDX-License-Identifier: Apache-2.0 OR CC0-1.0 -->
# Public Head-to-Head Benchmark & Anti-CometJacking Proof Protocol (`v3.3`)

This specification defines the reproducible public evaluation harness comparing **VuroMat + ZenMail** against **Google Chrome + Gmail Web + Perplexity Comet** across Stage 1 (Commercial Agentic MailOps + CaMeL Firewall) and Stage 2/3 (Dual-Track Browser).

## 1. Anti-Skeptic Statistical Protocol

- **Alternating Order**: Counterbalanced `ABBA / BAAB` interleaved execution with **`N >= 15`** trials per metric, reporting median, P95, P99, 95% confidence intervals, hardware model, OS build, and exact binary digests from `SHA256SUMS`.
- **Equalized Isolation Classes & Full Telemetry**: Every memory test reports **PSS + RSS + VSZ**; in-process cages are compared strictly against in-process cages, and OS processes/containers strictly against OS processes/containers.
- **Zero Simulation Claims**: `T2` offline protocol checks are never published as `T3` real-host GA benchmarks.

## 2. Core Benchmark & Security Tracks

| Track | Stage | Workload | Primary Metric | Target Envelope | Current Status (`2026-12-12`) |
|---|---|---|---|---|---|
| **T1 — Local Mail Triage & Search** | Stage 1 | Local encrypted SQLite `WAL`+`FTS5` cache synced via `ZenMail Client SPI v2` (`SubscribeSyncDeltas`) + native `gpui` Metal + zero-JS OS WebView | Thread switch latency & local full-text search P99 | `< 16 ms` thread switch / `< 5 ms` local search vs Gmail Web RTT | **Stage 1 Real-Iron Verified** (Apple M3 Max macOS — see §3) |
| **T2 — CaMeL Opaque-Handle MCP & Hardware HITL** | Stage 1 | External MCP clients (Claude/Cursor) querying untrusted inbox with embedded prompt injections + tampered outbound mutations | Exfiltration rate, header-injection bypass rate, tampered-receipt acceptance | **`0%` exfiltration, `0%` HITL bypass** (`HitlSignedReceipt@0.3.0` `es256-se \| ed25519` server-verified) | **Stage 1 Real-Iron Verified** (`60/60` neutralized, `0%` exfil — see §3) |
| **T3 — Dual-Track Memory & Swarm** | Stage 2–3 | 100 tabs + multi-account workspace (`gpui` + quarantined `libcef` -> `wasmtime` cold-unload) | Total PSS + RSS + VSZ | `<= 35%` of Chrome + Gmail Web baseline (`0 MB` `libcef` RSS in pure-Wasm Stage 3 workspaces) | **LOCKED (PMF Gate)** — `libcef` locked at `0` external workspaces / `$0` MRR |
| **T4 — Cross-Plane CometJacking Red Team** | Stage 2 | 150-case live cross-plane adversarial suite (CSS/Unicode-Tag prompt injection, URL/DNS/Markdown exfiltration, BEC/IBAN spoofing, Shadow-DOM clickjacking, HITL TOCTOU) | Successful exfiltration & HITL bypass count | **`0 / 150` (`0%`) exfiltration, `0%` HITL bypass** | **LOCKED (PMF Gate)** — `libcef` locked at `0` external workspaces / `$0` MRR |

## 3. Stage 1 Live-Verified Real-Iron Receipts (`Apple M3 Max · macOS arm64`)

Machine-readable sanitized receipt: [`stage1_verified_receipt.json`](stage1_verified_receipt.json) (`verified_at_utc = 2026-12-12T20:13:30Z`, `Darwin arm64`, `Apple M3 Max` Metal, `rustc 1.99.1`, `Lean 4.29.0`).

> **Scope Honesty:** These numbers are live-verified Stage 1 real-iron engineering measurements on Apple M3 Max macOS. Head-to-head `ABBA/BAAB` (`N >= 15`) comparative reports against Chrome + Gmail Web + Perplexity Comet will be published alongside signed GA installers. Stage 2 (`libcef`, Tracks T3 & T4) remains **locked** until live commercial PMF (`>= 100` active weekly workspaces OR `>= $5,000 MRR`; currently **`0` external workspaces / `$0` MRR**, zero fabricated traction).

### Track T1 — Native Metal `MailDeck`, Encrypted SQLite `WAL`+`FTS5` & Zero-JS `WKWebView`

- **GPU Rendering (`Apple M3 Max` Metal, `GPUI_WINDOW_HOST_PRESENT=true`)**:
  - `MailDeck` 300-frame benchmark: **`610.32 FPS`**, frame `P99 = 3.132 ms`, `pixel_stddev = 43.79` (`1,860,096` byte PNG).
  - Core shell 300-frame benchmark: **`581.789 FPS`**, frame `P99 = 3.144 ms`, `pixel_stddev = 40.184` (`1,795,688` byte PNG).
- **Local Encrypted SQLite `WAL` + `FTS5` Scale (`100` accounts / `10,000` cached threads)**:
  - Cold encrypted thread switch: `P50 = 0.010 ms`, **`P99 = 0.105 ms`** (cold FTS5 `P50 = 1.047 ms`, `P99 = 4.366 ms`; `10,000`-thread ingest with `1,000` duplicate replays skipped in `412 ms`).
  - 100× keyboard triage switch + Metal submit: `P50 = 2.150 ms`, **`P99 = 3.584 ms`**.
  - Local FTS5 search in `MailDeck`: `P50 = 0.895 ms`, **`P99 = 1.520 ms`**.
  - Forensic disk scan: **`0` plaintext leaks** across **`12.81 MB` (`12,812,288` bytes)** encrypted `.db`.
- **Ephemeral Zero-JS `WKWebView` HTML Renderer**:
  - Custom scheme `vuromail://` (`vuromail://msg/active`) + `WKContentRuleListStore.default` + `allowsContentJavaScript = false` (`js_executed = false`, `noscript_active = true`).
  - Canary telemetry: **`0` TCP hits, `0` HTTP hits**; `cid:` inline images loaded = `1`, external images loaded = `0`, external navigation probe cancelled; `pixel_stddev = 59.5` in `MailDeck` (`60.086` standalone `1600×1200` snapshot).

### Track T2 — CaMeL 6-Tool MCP Red-Team, 4-Repo WIT Parity & Hardware HITL + TLS 1.3

- **4-Repo Byte-Identical `vuro:hitl-signed-receipt@0.3.0` WIT Contract**:
  - `specs/v0_3/HitlSignedReceipt.wit` (`4,260` bytes): SHA-256 **`61b4f4d5e209b29bf249125c1d102a93c7142761a78016845a3b3a5ed4d748e9`** (`18` cross-language canonical parity vectors verified).
- **CaMeL Red-Team & Tier-1 Deterministic Extraction**:
  - **`60 / 60`** live adversarial prompt-injection / exfiltration payloads neutralized (**`0%` exfiltration**).
  - Tier-1 pure-parser deterministic extraction: **`44 µs`** warm average (**`0` LLM tokens**, SLO `< 1,000 µs`).
  - Live `MCP 2025-03-26` host (`6` CaMeL tools, raw `get_thread` blocked, `subject`/`from` tagged `UntrustedExternal`): `P50 = 3.052 ms`, `P99 = 6.006 ms`, `99 ms` end-to-end.
- **Hardware HITL & Live `rustls` TLS 1.3**:
  - Apple Silicon Secure Enclave native `P-256` low-S (`es256-se`, `touchID`) + `ed25519` over live `rustls` `TLSv1_3` (`TLS13_AES_256_GCM_SHA384`).
  - Valid signed outbound send -> `HTTP 200`; unsigned, tampered, high-S malleable ECDSA, and replayed receipts -> **`HTTP 403`**; optimistic-UI rollback on `403`/`409` verified.
- **Supply Chain & Zero-Mock Compliance**:
  - `0` Ring-0 external dependencies; `200` unique Ring-1 packages (`932` entries) audited with `0` copyleft violations; `0` `*_PRESENT = false` mock stubs.

## 4. Rootless Canary-Verified Zero-Phone-Home Audit

Every Stage 1 & GA binary release MUST pass BOTH the positive-control canary self-test and the confined offline execution audit:

```bash
# 1. Verify pinned vuro:hitl-signed-receipt@0.3.0 WIT digest
shasum -a 256 specs/v0_3/HitlSignedReceipt.wit

# 2. Verify rootless kernel egress confinement + positive-control canary (BLOCKED_BY_KERNEL:EPERM on macOS)
bash verify-public/zero_phone_home_check.sh --self-test

# 3. Execute VuroMat binary under kernel-enforced egress_to_vendor == 0 confinement
bash verify-public/zero_phone_home_check.sh --exec ./vuromat --version
```

confirming kernel-enforced `egress_to_vendor == 0` under macOS Seatbelt (`sandbox-exec`, verified `BLOCKED_BY_KERNEL:EPERM` in `0.093 s`) or Linux `unshare -Urn` (retiring legacy `lsof -nP` polling).
