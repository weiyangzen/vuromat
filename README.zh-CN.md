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

- **Stage 1 — 商业 Agentic 邮件工作台与 CaMeL 防火墙**：
  - **1a（零切换阻力模式）**：无头不透明句柄 CaMeL MCP 代理 + 硬件 `ES256` TouchID / `Ed25519` YubiKey 菜单栏审批器，不换 Gmail/Superhuman/Apple Mail 即可当天接上 Claude Desktop / Cursor。
  - **1b（原生极速模式）**：120 FPS 原生 `gpui` `MailDeck` + 本地加密 SQLite/FTS5（`<16 ms` 切线程）+ 零 JS 临时 OS WebView（macOS `WKWebView` `vuromail://` + `WKContentRuleListStore` + `allowsContentJavaScript = false`），正文由 `.vuro` 零 XSS 消毒器喂入。
- **Stage 2 — 可验证双轨浏览器** *(达到 Stage 1 PMF：`>= 100` 周活工作区或 `>= $5,000 MRR` 后解锁)*：动态链接真 `libcef`（`CompatPane`）OS 沙箱隔离 + Airspace 合成器 + 48h CVE 补丁 SLA。
- **Stage 3 — 开放标准 Wasm32/WebGPU 加速器** *(达到 Stage 2 `>= 1,000` WAU 后解锁)*：基于 `wasmtime` AOT 无 JIT 运行标准 `\0asm` `.vrb` 并在纯 Wasm 工作区冷卸载 `libcef` 至 `0 MB` RSS，同时所有应用仍在 Chrome/Safari/Firefox 上一致运行。

---

## 开放协议契约与公开验证套件（Apache-2.0 / CC0）

- [`specs/v0_3/HitlSignedReceipt.wit`](specs/v0_3/HitlSignedReceipt.wit) — 算法标记非对称 HITL 审批回执（Apple Secure Enclave `es256-se` P-256 + YubiKey/CI `ed25519`，与 `weiyangzen/vuro` 字节级一致）。
- [`specs/v0_2/`](specs/v0_2/) — 冻结 `@0.2.0` 契约文件。
- [`specs/IfcBroker_Theorem_Spec.md`](specs/IfcBroker_Theorem_Spec.md) — `(Integrity × Confidentiality)` 乘积格非外泄公开定理规范（含邮件 `subject`/`from` 显示名强制标为 `Integrity::UntrustedExternal`）。
- [`verify-public/zero_phone_home_check.sh`](verify-public/zero_phone_home_check.sh) — 免 Root 跨 OS 内核级零回传审计脚本（macOS Seatbelt / Linux `unshare -Urn`），内建强制正对照金丝雀探针（`--self-test`）。
- [`verify-public/cometjacking_benchmark_spec.md`](verify-public/cometjacking_benchmark_spec.md) — 可复现 `ABBA/BAAB`（`N >= 15`）公开基准与反 CometJacking 评测协议。

---

## 安全与支持

- **安全漏洞上报**：请阅读 [SECURITY.md](SECURITY.md)，切勿在公开 Issue 中披露未修复漏洞。
- **缺陷反馈与需求建议**：请使用 [GitHub Issue Templates](.github/ISSUE_TEMPLATE/config.yml)。
- **许可协议**：VuroMat 二进制发行版采用商业许可；`specs/` 与 `verify-public/` 采用 Apache-2.0 / CC0。详见 [LICENSE](LICENSE)。
