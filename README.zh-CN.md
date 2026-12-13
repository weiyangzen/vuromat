# VuroMat — 公开分发专用仓库（Release-Only）

> ### **Verify Upfront, Run Optimally.** — 前置验证，极致运行。
> 基于 **[Vuro](https://vurolang.com)**（`Vuro` 语言 + `VuroCore` 引擎）构建

> **闭源商业分发声明（`v3.3`）**
> 本仓库（`weiyangzen/vuromat`）是 **VuroMat**（可验证 Agentic 邮件工作台、CaMeL IFC 防火墙与双轨浏览器）的**公开 Release-Only 分发仓库**。
> 闭源商业研发位于私有仓库 `zenkit-labs/vuromat`。
> **本仓库不包含任何闭源源码。** 仅公开发布：签名公证的二进制发行版索引、`SHA256SUMS` + Ed25519/TUF 校验指南、安全披露与 48h CVE 公告、Apache-2.0/CC0 开放协议 WIT IDL（`@0.2.0` 与 `@0.3.0`）、公开形式化定理规范，以及免 Root 金丝雀校验的公开审计脚本。

[English](README.md)

---

## 四仓库解耦架构边界（`D2=A`, `D3=A`, `D4=A`）

VuroMat 采用彻底解耦的 **4 仓库 Open-Core 架构**，开源语言**绝不锁死于闭源浏览器**：

| 层级 | 仓库 | 可见性与协议 | 职责范围 |
|---|---|---|---|
| **开源底层语言与引擎** | [`weiyangzen/vuro`](https://github.com/weiyangzen/vuro) | **公开** · Apache-2.0（零 Copyleft） | 100% 独立可用的 `Vuro` 零 GC 静态语言（`Wasm32`、`WGSL`、ISO C11/零 `node-gyp` N-API、通用 PTX）、Lean 4 TCB + 可选 Alive2 级 `--verify-ir`（`20/20` 变异门禁）、`VuroHostABI v2`、OS 沙箱与开放 WIT 协议（`@0.2.0` & `@0.3.0`）。在 Chrome/Safari/Firefox/Node/Bun/Linux 上完整可用。 |
| **闭源客户端与安全防火墙** | `zenkit-labs/vuromat` | **私有** · 商业闭源 | **Stage 1**：零切换阻力无头 CaMeL 不透明句柄 MCP 防火墙 + 硬件 `ES256`/`Ed25519` TouchID 审批器 + 原生 120Hz `gpui` & 零 JS OS WebView `MailDeck`（本地加密 SQLite/FTS5 `<16 ms` 缓存）。**Stage 2** *(PMF 门禁后解锁)*：动态链接真 `libcef` 双轨浏览器。**Stage 3**：开放标准 `wasmtime` Wasm32/WebGPU 加速器（`0 MB` `libcef` 冷卸载）。 |
| **闭源邮件服务** | `zenkit-labs/zenmail-api` | **私有** · 商业闭源 | 生产级统一邮件引擎（Node.js/TS + PostgreSQL 17 + Redis 8，内嵌真实 `.vuro` 编译的 `.node` RFC 5322/MIME 与零 XSS HTML 消毒模块、Flat 无限邮箱、预认证 CASA Tier-2 托管 OAuth 伞、ColdSire 送达率、CaMeL 6 工具 OAuth 2.1 MCP 与服务端 `HitlSignedReceipt@0.3.0` 验签）。 |
| **公开分发仓** *(本仓)* | [`weiyangzen/vuromat`](https://github.com/weiyangzen/vuromat) | **公开** · 商业二进制许可 + Apache-2.0（`specs/`, `verify-public/`） | 签名发行版、TUF 校验、`SECURITY.md`、开放 WIT 契约、公开 `IfcBroker` 定理规范与金丝雀审计脚本。 |

---

## 分阶段交付路线（`Stage 1 -> Stage 2 -> Stage 3`）

- **Stage 1 — 商业 Agentic 邮件工作台与 CaMeL 防火墙** *（已在 Apple M3 Max macOS 真机实测验证，详见 [`verify-public/stage1_verified_receipt.json`](verify-public/stage1_verified_receipt.json)）*：
  - **1a（零切换阻力模式）**：无头不透明句柄 CaMeL MCP 代理 + 硬件 `ES256` TouchID / `Ed25519` YubiKey 菜单栏审批器，不换 Gmail/Superhuman/Apple Mail 即可当天接上 Claude Desktop / Cursor。
  - **1b（原生极速模式）**：120+ FPS 原生 `gpui` Metal `MailDeck` + 本地加密 SQLite `WAL`+`FTS5`（`<16 ms` 切线程）+ 零 JS 临时 OS WebView（macOS `WKWebView` `vuromail://` + `WKContentRuleListStore` + `allowsContentJavaScript = false`），正文由 `.vuro` 零 XSS 消毒器喂入。
- **Stage 2 — 可验证双轨浏览器（真 Stock `libcef 156`）** *（Apple M3 Max 真机工程与安全 **100% 实测通过**，详见 [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json)；外部商业上线仍诚实锁定于外部 PMF 门禁：`>= 100` 外部周活工作区或 `>= $5,000 MRR` + `>= 1,000` WAU；当前为 **`0` 外部工作区 / `$0` MRR**）*：动态链接官方 Spotify `libcef`（`156.0.34+chromium-156.0.8078.129`、0 静态 LGPL）+ Apple Seatbelt 沙箱 + `IOSurface`/`CALayerHost` Metal 合成（`633.8 Hz`）+ MV3 隔离 + ClearKey/Widevine/FairPlay EME + VideoToolbox 4K / Metal 4K60 + QUIC/HTTP3/mTLS + Seatbelt `PDFKit`/`SIGSTOP` 冻结 + **`150/150` 跨平面 CometJacking 红队零外泄** + **100 万行 SQLite FTS5（`P99 = 1.016 ms`）与 `N=16` `ABBA/BAAB` 对比真实 Google Chrome 159**。
- **Stage 3 — 开放标准 Wasm32/WebGPU 加速器（`VuroSurface`）** *（工程与开放 Web 无锁定 **100% 真机实测通过**，详见 [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json)；商业 GA 签发诚实等待外部 PMF）*：基于 Ring-1 `wasmtime 29` AOT 无 JIT 执行 `weiyangzen/vuro` `v1.5.0` 标准 `\0asm` `.vrb`（`680.1 FPS` Metal、391 镜像 **0 V8 / 0 CEF**），纯 Wasm 工作区将 `libcef` 从 `59.8 MiB` 冷卸载至 **`0 B` RSS 仅 `3.40 ms`**（`N=10` 冷重启 `P95 = 35.52 ms`），实测 `5.18–7.31 ms` `.vuro` Wasm HMR、E2EE TLS 1.3 盲中继 CRDT 同步、`EXT-03` Swift `WKWebView` 移动伴侣（0 CEF/V8），并验证 **`16/16` `.vuro` 应用在 `VuroSurface wasmtime 29 == Node v22 == Google Chrome 159` 三端比特级一致（0 私有导入）**。

---

## Stage 1 真机实测验证回执（`Apple M3 Max · macOS arm64`）

以下结果全部于 `2026-12-12T20:13:30Z` 在真实 Apple M3 Max macOS 硬件（`Darwin arm64`、`rustc 1.99.1`、`Lean 4.29.0`）上实测产出。完整脱敏机器可读回执见 [`verify-public/stage1_verified_receipt.json`](verify-public/stage1_verified_receipt.json)（Apache-2.0 / CC0，不含任何内部路径或闭源源码）：

| 验证维度 | 实测结果 | 说明 |
|---|---|---|
| **四仓字节级一致 `HitlSignedReceipt@0.3.0` WIT** | **`4,260` 字节**，SHA-256 `61b4f4d5e209b29bf249125c1d102a93c7142761a78016845a3b3a5ed4d748e9` | `weiyangzen/vuro`、`weiyangzen/vuromat`、`zenkit-labs/vuromat`、`zenkit-labs/zenmail-api` 四仓字节级一致；已通过 `18` 组跨语言签名/验签一致性测试向量 |
| **CaMeL 6 工具 MCP 与实时红队对抗** | **`60 / 60` 全部拦截（`0%` 外泄率）**；Tier-1 确定性提取 **`44 µs`（`0` LLM token）** | 外部 MCP 禁用裸 `get_thread`；`subject`/`from` 邮件头强制标记 `UntrustedExternal`；实机 MCP `2025-03-26` 调用 `P50 = 3.052 ms`、`P99 = 6.006 ms`（端到端 `99 ms`） |
| **硬件 HITL（`ES256` SE + `Ed25519`）与 TLS 1.3** | Apple Secure Enclave `P-256` low-S（`touchID`）+ `Ed25519` + 真实 `rustls` `TLSv1_3`（`TLS13_AES_256_GCM_SHA384`） | 合法硬件签名发信 `HTTP 200`；未签名、篡改载荷、High-S 可延展签名与重放回执均被拒绝（`HTTP 403`）；已验证 `403`/`409` 乐观 UI 自动回滚 |
| **Apple M3 Max Metal `MailDeck` 与加密 SQLite `WAL`+`FTS5`** | **`610.32 FPS`**（300 帧基准，帧耗时 `P99 = 3.132 ms`，`pixel_stddev = 43.79`）；**`100` 账户 / `10,000` 线程**；冷切线程 **`P99 = 0.105 ms`**；100× 键盘分拣 + Metal 提交 **`P99 = 3.584 ms`**；FTS5 **`P99 = 1.520 ms`** | `GPUI_WINDOW_HOST_PRESENT=true`；对 `12.81 MB`（`12,812,288` 字节）加密 `.db` 执行取证扫描检出 **`0` 明文泄露**；主壳体 300 帧 Metal 基准 `581.789 FPS`（`pixel_stddev = 40.184`） |
| **Apple WebKit `WKWebView` 零 JS 正文渲染** | **`0` TCP / `0` HTTP 金丝雀外联命中**；`pixel_stddev = 59.5`（独立 `1600×1200` 快照 `60.086`） | `vuromail://` 自定义协议 + `WKContentRuleListStore.default` + `allowsContentJavaScript = false`；`cid:` 内嵌图加载成功（`1`），外链图加载为 `0`，外部导航探针被拦截取消 |
| **免 Root Seatbelt 零回传金丝雀审计** | 正对照外联金丝雀 **`BLOCKED_BY_KERNEL:EPERM`**（`0.093 s`）；回环负对照 `PASS` | 真实编译的 `vuromat 0.3.0`（`GPUI_WINDOW_HOST_PRESENT=true`）已通过 `verify-public/zero_phone_home_check.sh` 在 `sandbox-exec` 禁止非回环出站约束下运行验收 |
| **供应链合规与零 Mock 扫描** | Ring-0 外部依赖 **`0`**；Ring-1 审计 **`200`** 个去重依赖包（`932` 条目），Copyleft 违规 **`0`** | Stage 1 全部二进制中 `*_PRESENT = false` 假桩数量为 `0` |

> **诚实商业 PMF 门禁声明（`63 / 65` 工程 100% 闭环 · 仅 `2 / 65` 外部商业 PMF 门禁保持开启）：**
> Stage 1、Stage 2、Stage 3 全部 **63 项真铁工程、安全与形式化验证节点**（`32` 个 Ring-1 Crate、`4,717` 依赖条目 0 Copyleft、0 假桩、Lean 4 `b3elean` 65 节点形式化认证）均已在 Apple Silicon 真机实测通过（详见 [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json)）。商业 GA 终签（`VM-M-15` 与 `VM-M-07`）诚实保持未通过状态，等待真实外部客户增长（`>= 100` 周活工作区或 `>= $5,000 MRR` 及 `>= 1,000` WAU）。当前实测外部客户数据为 **`0` 周活工作区、`$0` MRR**——绝不虚构任何增长或收入数据。

### 可复现的本地独立校验命令

```bash
# 1. 校验固定版本的 vuro:hitl-signed-receipt@0.3.0 WIT 摘要（预期：61b4f4d5e209b29bf249125c1d102a93c7142761a78016845a3b3a5ed4d748e9）
shasum -a 256 specs/v0_3/HitlSignedReceipt.wit

# 2. 运行免 Root 内核出站隔离与正对照金丝雀自检（macOS Seatbelt / Linux unshare -Urn）
bash verify-public/zero_phone_home_check.sh --self-test

# 3. 在内核强制 egress_to_vendor == 0 隔离下执行 VuroMat 二进制
bash verify-public/zero_phone_home_check.sh --exec ./vuromat --version
```

---

## 开放协议契约与公开验证套件（Apache-2.0 / CC0）

- [`specs/v0_3/HitlSignedReceipt.wit`](specs/v0_3/HitlSignedReceipt.wit) — 算法标记非对称 HITL 审批回执（Apple Secure Enclave `es256-se` P-256 + YubiKey/CI `ed25519`，与 `weiyangzen/vuro` 字节级一致，SHA-256 `61b4f4d5e209b29bf249125c1d102a93c7142761a78016845a3b3a5ed4d748e9`）。
- [`specs/v0_2/`](specs/v0_2/) — 冻结 `@0.2.0` 契约文件。
- [`specs/IfcBroker_Theorem_Spec.md`](specs/IfcBroker_Theorem_Spec.md) — `(Integrity × Confidentiality)` 乘积格非外泄公开定理规范（含邮件 `subject`/`from` 显示名强制标为 `Integrity::UntrustedExternal`）。
- [`verify-public/stage1_verified_receipt.json`](verify-public/stage1_verified_receipt.json) — Apple M3 Max macOS Stage 1 真机安全与性能实测脱敏公开回执（Apache-2.0 / CC0）。
- [`verify-public/stage2_stage3_verified_receipt.json`](verify-public/stage2_stage3_verified_receipt.json) — 覆盖全部 `63/65` 真铁工程节点的脱敏公开回执（Stage 2 真 `libcef 156`、`150/150` 红队零外泄、100 万行 FTS5 与 `N=16` Chrome 159 对比；Stage 3 `wasmtime 29`、`0 B` 冷卸载与 `16/16` 开放 Web 无锁定一致）。
- [`verify-public/zero_phone_home_check.sh`](verify-public/zero_phone_home_check.sh) — 免 Root 跨 OS 内核级零回传审计脚本（macOS Seatbelt / Linux `unshare -Urn`），内建强制正对照金丝雀探针（`--self-test`）。
- [`verify-public/cometjacking_benchmark_spec.md`](verify-public/cometjacking_benchmark_spec.md) — 可复现 `ABBA/BAAB`（`N >= 15`）公开基准、Stage 1 实测基线与反 CometJacking 评测协议。

---

## 安全与支持

- **安全漏洞上报**：请阅读 [SECURITY.md](SECURITY.md)，切勿在公开 Issue 中披露未修复漏洞。
- **缺陷反馈与需求建议**：请使用 [GitHub Issue Templates](.github/ISSUE_TEMPLATE/config.yml)。
- **许可协议**：VuroMat 二进制发行版采用商业许可；`specs/` 与 `verify-public/` 采用 Apache-2.0 / CC0。详见 [LICENSE](LICENSE)。
