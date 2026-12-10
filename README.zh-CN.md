# VuroMat — 公开分发专用仓库（Release-Only）

> ### **Verify Upfront, Run Optimally.** — 前置验证，极致运行。
> 基于 **[Vuro](https://vurolang.com)**（`Vuro` 语言 + `VuroCore` 引擎）构建

> **闭源商业分发声明**
> 本仓库（`weiyangzen/vuromat`）是 **VuroMat**（Virtual Matrix — 双平面 Agentic 浏览器与可验证工作台）的**公开 Release-Only 分发仓库**。
> 闭源商业研发位于私有仓库 `zenkit-labs/vuromat`。
> **本仓库不包含任何闭源源码。** 仅公开发布：签名公证的二进制发行版索引、`SHA256SUMS` + Ed25519/TUF 校验指南、安全披露与 48h CVE 公告、公开 Issue 追踪、Apache-2.0/CC0 开放协议 WIT IDL，以及可复现的公开安全/性能验证套件。

[English](README.md)

---

## 四仓库解耦架构边界

VuroMat 采用彻底解耦的 **4 仓库 Open-Core 架构**：

| 层级 | 仓库 | 可见性与协议 | 职责范围 |
|---|---|---|---|
| **开源底层引擎** | [`weiyangzen/vuro`](https://github.com/weiyangzen/vuro) | **公开** · Apache-2.0（零 Copyleft） | `Vuro` 零 GC 静态语言、`VuroCore` C11/Wasm32/MLIR/GPU 引擎（102 条 Lean 4 定理，0 `sorry`）、`VuroHostABI v2`、OS 级沙箱、SIMD 流式内核与开放 WIT 协议 |
| **闭源浏览器本体** | `zenkit-labs/vuromat` | **私有** · 商业闭源 | 双平面虚拟矩阵浏览器（`VuroSurface` + 隔离 `CompatPane`）、Lean 4 IFC 代理 + CaMeL 双 LLM 反 CometJacking 内核、Apache-2.0 `gpui`/Vello 120Hz 壳、OS 沙箱 Agent 蜂群与 120Hz MailDeck |
| **闭源邮件服务** | `zenkit-labs/zenmail-api` | **私有** · 商业闭源 | 统一邮件引擎与服务（Native Rust + `VuroCore` IMAP/Gmail/Graph/JMAP 同步、`< 3 ms` 100 万封本地加密 `SoaStore`/FTS5/向量检索、商业许可 MTA 送达率、OAuth 2.1 MCP），仅通过 `ZenMail Client SPI v2` 解耦对接 |
| **公开分发仓** *(本仓)* | [`weiyangzen/vuromat`](https://github.com/weiyangzen/vuromat) | **公开** · 商业二进制许可 + Apache-2.0（`specs/`, `verify-public/`） | 签名发行版、TUF 校验、`SECURITY.md`、公开 Issue 模板、开放 WIT 契约与可复现评测脚本 |

---

## 核心特性

- **双平面虚拟矩阵（Dual-Plane Virtual Matrix）**：
  - **Plane A（`VuroSurface`）**：基于 Apache-2.0 `gpui`/Vello 与 `.vuro -> Wasm32/WebGPU` 的 120 FPS 原生 GPU 面板，零 V8 开销。
  - **Plane B（`CompatPane`）**：跨进程 OS 沙箱隔离的传统 Web 兼容窗格（`Seatbelt` / `seccomp-bpf + Landlock` / `AppContainer`），对本地钥匙串与邮件 Token 零可见，承诺 **48 小时 CVE 快速补丁 SLA**。
- **反 CometJacking 零外泄安全内核**：
  - **CaMeL 双 LLM 上下文硬隔离**：不可信网页 DOM 与外部邮件先经零工具、零网络权限的隔离阅读模型（支持 MLX/vLLM/GGUF 本地零出境运行）抽取类型化 Schema，再交给特权规划模型。
  - **每轮出站 URL 污点防火墙**：阻断由受污染邮件或密钥动态拼装的 URL/DNS/Markdown 图片外泄。
  - **硬件签名 HITL**：一切外部写操作（发信、转账、删除）必须提供 `payload_sha256` + TouchID / Passkey / YubiKey 硬件签名的 `HitlSignedReceipt`。
- **解耦式本地优先 MailDeck**：通过 `ZenMail Client SPI v2` + OAuth 2.1 MCP 对接 `ZenMail`，并在零 JS、零网络的临时 OS 沙箱窗格内无损渲染 HTML 邮件正文。
- **零回传离线许可（Zero-Phone-Home）**：支持离线 Ed25519 Flat 许可（离线模式 `egress_to_vendor == 0`）、企业 SAML/OIDC/SCIM 席位管理与一键全量导出。

---

## 发行版签名校验（`SHA256SUMS` + TUF）

从 [GitHub Releases](https://github.com/weiyangzen/vuromat/releases) 下载安装包后，请先验证完整性与签名：

```bash
# 1. 校验 SHA-256 摘要
shasum -a 256 -c SHA256SUMS --ignore-missing

# 2. 校验 Ed25519 / TUF 发布签名（公钥随首个 GA 发行版一并发布）
# openssl pkeyutl -verify -pubin -inkey vuromat-release-ed25519.pub -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig

# 3. macOS 验证 Apple Developer ID 公证票据
spctl -a -vvv -t install VuroMat-*.dmg
```

---

## 开放协议契约与公开验证套件

为保证生态互操作与第三方独立审计，以下目录按 **Apache-2.0 / CC0** 开源：

- [`specs/SemanticMembrane.wit`](specs/SemanticMembrane.wit) — 跨进程 DOM/AXTree 语义差分与确定性坐标动作协议（与 `weiyangzen/vuro` `PLT-018` 对齐）。
- [`specs/HitlSignedReceipt.wit`](specs/HitlSignedReceipt.wit) — 硬件签名 HITL 审批回执协议。
- [`specs/AgentCapabilityManifest.wit`](specs/AgentCapabilityManifest.wit) — 最小权限 Agent 能力衰减清单协议。
- [`verify-public/zero_phone_home_check.sh`](verify-public/zero_phone_home_check.sh) — 离线模式零供应商外联（`egress_to_vendor == 0`）独立验证脚本。
- [`verify-public/cometjacking_benchmark_spec.md`](verify-public/cometjacking_benchmark_spec.md) — 对比 Chrome + Gmail + Perplexity Comet 的公开 `ABBA/BAAB`（`N=7`）评测规范。

---

## 安全与支持

- **安全漏洞上报**：请阅读 [SECURITY.md](SECURITY.md)，切勿在公开 Issue 中披露未修复漏洞。
- **缺陷反馈与需求建议**：请使用 [GitHub Issue Templates](.github/ISSUE_TEMPLATE/config.yml)。
- **许可协议**：VuroMat 二进制发行版采用商业许可；`specs/` 与 `verify-public/` 采用 Apache-2.0 / CC0。详见 [LICENSE](LICENSE)。
