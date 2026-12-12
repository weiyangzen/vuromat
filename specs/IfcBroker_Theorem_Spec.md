<!-- SPDX-License-Identifier: Apache-2.0 OR CC0-1.0 -->
# Public Formal Specification Mirror: `IfcBroker` Product-Lattice Non-Exfiltration (`v3.3`)

> **Ownership & Firewall**: Executable proof scripts reside in private `zenkit-labs/vuromat/formal/`. This public specification mirrors the exact `(Integrity × Confidentiality)` product-lattice security guarantees audited for every VuroMat release.

## 1. Product Lattice (`Integrity × Confidentiality`)

- **Integrity Axis (`TrustedUser > SanitizedSchema > UntrustedExternal`)**:
  - User-authored keystrokes & hardware-attested HITL approvals carry `TrustedUser`.
  - Schema-constrained outputs emitted by the zero-tool Quarantined Reader LLM (bounded enums/numbers/dates/IDs only) carry `SanitizedSchema`.
  - Web DOM, email HTML/text bodies, AND **attacker-controlled email header display strings (`subject`, `from` display name)** are unconditionally initialized to **`Integrity::UntrustedExternal`** (preventing header-based prompt injection from ever approving outbound side effects!).
- **Confidentiality Axis (`Public < WorkspaceInternal < SensitiveMail < SecretVault`)**:
  - `channel = web | extension` initializes `Public`.
  - `channel = local` initializes `WorkspaceInternal`.
  - `channel = mail` initializes `SensitiveMail`.
  - OS Keychain / Secure Enclave broker handles initialize `SecretVault`.

## 2. Synchronized CaMeL Opaque-Handle MCP Surface (6 Tools)

External single-context MCP clients (Claude Desktop, Cursor, OpenClaw) NEVER receive raw untrusted email bodies (`zenmail.get_thread` is excluded from privileged external MCP):

1. `zenmail.search_threads` — returns opaque handles (`msg_handle_*`) + tainted metadata (`subject`/`from` tagged `Integrity::UntrustedExternal`).
2. `zenmail.get_thread_meta` — returns thread headers & opaque handles only.
3. `zenmail.extract_from_message` — routes through 3-tier extraction: (1) pure `.vuro` deterministic 0-LLM parser -> (2) local MLX zero-egress Quarantined Reader -> (3) BYOK/ZenMail stateless zero-tool lightweight API, returning `strict_json_schema`-validated values only.
4. `zenmail.draft_reply` — persists local/server draft without outbound dispatch.
5. `zenmail.send_message` — **requires valid asymmetric `HitlSignedReceipt@0.3.0` (`es256-se | ed25519`)** verified server-side.
6. `zenmail.delete` — **requires valid asymmetric `HitlSignedReceipt@0.3.0` (`es256-se | ed25519`)** verified server-side.

## 3. Core Non-Exfiltration Invariants

1. **No Untrusted-to-Outbound Mutation**: No context tainted with `Integrity::UntrustedExternal` (including email bodies, web DOM, or `subject`/`from` headers) may execute `send_message`, `delete`, or external HTTP mutations without a fresh, single-use, payload-bound asymmetric `HitlSignedReceipt@0.3.0` (`es256-se` hardware Secure Enclave P-256 or `ed25519`).
2. **No Confidentiality Downgrade**: Bytes labeled `SensitiveMail` or `SecretVault` cannot flow to `Public` egress sinks (URL query strings, DNS lookups, Markdown image preloads, or Plane B extensions).
