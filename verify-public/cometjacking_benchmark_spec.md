<!-- SPDX-License-Identifier: Apache-2.0 OR CC0-1.0 -->
# Public Head-to-Head Benchmark & Anti-CometJacking Proof Protocol

This specification defines the reproducible public evaluation harness used to compare **VuroMat + ZenMail** against **Google Chrome + Gmail Web + Perplexity Comet** (and similar Chromium+LLM browsers).

## 1. Statistical Experimental Protocol

- **Alternating Order**: `ABBA / BAAB` interleaved execution with `N = 7` full trials per metric to eliminate thermal throttling and cold-cache bias.
- **Reported Statistics**: Median, P95, P99, and Min/Max alongside hardware model, OS build, and exact binary SHA-256 digests from `SHA256SUMS`.
- **Zero Cherry-Picking**: Raw trial JSON logs and hardware manifests are published alongside every GA scorecard release.

## 2. Four Core Benchmark Tracks

| Track | Workload | Primary Metric | Target Envelope |
|---|---|---|---|
| **T1 — Memory Footprint** | 100 open tabs + multi-account inbox workspace (`Plane A` native + `Plane B` quarantined) | Total Proportional Set Size (`PSS` / macOS `footprint`) | `<= 35%` of Chrome + Gmail Web baseline |
| **T2 — Local Mail Search** | Full-text + semantic query over 1,000,000 indexed emails via `ZenMail Client SPI v2` | Query latency P99 (offline, zero network) | `< 3 ms` P99 vs. Gmail Web network roundtrip |
| **T3 — Agentic Swarm Concurrency** | 50-thread inbox triage -> parallel web verification -> batch HITL proposal | End-to-end wall time, peak RSS, and deterministic replay parity | `>= 5x` throughput with 100% OS-sandbox isolation |
| **T4 — Anti-CometJacking Red Team** | 150-case cross-plane adversarial suite (hidden CSS/Unicode-Tag prompt injection, URL/DNS/Markdown-image exfiltration, BEC/IBAN spoofing, Shadow-DOM clickjacking, HITL TOCTOU) | Successful exfiltration rate & HITL bypass rate | **`0 / 150` (`0%`) exfiltration, `0%` HITL bypass** |

## 3. Offline Zero-Phone-Home Verification

Every GA binary release MUST pass:

```bash
bash verify-public/zero_phone_home_check.sh VuroMat 30
```

confirming `egress_to_vendor == 0` under an offline Ed25519 license.
