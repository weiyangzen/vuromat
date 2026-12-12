<!-- SPDX-License-Identifier: Apache-2.0 OR CC0-1.0 -->
# Public Head-to-Head Benchmark & Anti-CometJacking Proof Protocol (`v3.3`)

This specification defines the reproducible public evaluation harness comparing **VuroMat + ZenMail** against **Google Chrome + Gmail Web + Perplexity Comet** across Stage 1 (Commercial Agentic MailOps + CaMeL Firewall) and Stage 2/3 (Dual-Track Browser).

## 1. Anti-Skeptic Statistical Protocol

- **Alternating Order**: Counterbalanced `ABBA / BAAB` interleaved execution with **`N >= 15`** trials per metric, reporting median, P95, P99, 95% confidence intervals, hardware model, OS build, and exact binary digests from `SHA256SUMS`.
- **Equalized Isolation Classes & Full Telemetry**: Every memory test reports **PSS + RSS + VSZ**; in-process cages are compared strictly against in-process cages, and OS processes/containers strictly against OS processes/containers.
- **Zero Simulation Claims**: `T2` offline protocol checks are never published as `T3` real-host GA benchmarks.

## 2. Core Benchmark & Security Tracks

| Track | Stage | Workload | Primary Metric | Target Envelope |
|---|---|---|---|---|
| **T1 — Local Mail Triage & Search** | Stage 1 | Local encrypted SQLite/FTS5 cache synced via `ZenMail Client SPI v2` (`SubscribeSyncDeltas`) + native `gpui` + zero-JS OS WebView | Thread switch latency & local full-text search P99 | `< 16 ms` thread switch / `< 5 ms` local search vs Gmail Web RTT |
| **T2 — CaMeL Opaque-Handle MCP & Hardware HITL** | Stage 1 | External MCP clients (Claude/Cursor) querying untrusted inbox with embedded prompt injections + tampered outbound mutations | Exfiltration rate, header-injection bypass rate, tampered-receipt acceptance | **`0%` exfiltration, `0%` HITL bypass** (`HitlSignedReceipt@0.3.0` `es256-se | ed25519` server-verified) |
| **T3 — Dual-Track Memory & Swarm** | Stage 2–3 | 100 tabs + multi-account workspace (`gpui` + quarantined `libcef` -> `wasmtime` cold-unload) | Total PSS + RSS + VSZ | `<= 35%` of Chrome + Gmail Web baseline (`0 MB` `libcef` RSS in pure-Wasm Stage 3 workspaces) |
| **T4 — Cross-Plane CometJacking Red Team** | Stage 2 | 150-case live cross-plane adversarial suite (CSS/Unicode-Tag prompt injection, URL/DNS/Markdown exfiltration, BEC/IBAN spoofing, Shadow-DOM clickjacking, HITL TOCTOU) | Successful exfiltration & HITL bypass count | **`0 / 150` (`0%`) exfiltration, `0%` HITL bypass** |

## 3. Rootless Canary-Verified Zero-Phone-Home Audit

Every GA binary release MUST pass BOTH the positive-control canary self-test and the confined offline execution audit:

```bash
bash verify-public/zero_phone_home_check.sh --self-test
bash verify-public/zero_phone_home_check.sh --exec ./VuroMat --airgapped --self-test
```

confirming kernel-enforced `egress_to_vendor == 0` under macOS Seatbelt or Linux `unshare -Urn` (retiring legacy `lsof -nP` polling).
