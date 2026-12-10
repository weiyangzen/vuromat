# Security Policy (`VuroMat`)

## Reporting a Vulnerability

**Do not open a public GitHub issue for security vulnerabilities.**

Please report suspected vulnerabilities privately via GitHub Private Vulnerability
Reporting on `weiyangzen/vuromat` (Security tab -> *Report a vulnerability*) or via
`security@zenkitlabs.com` with:
- Affected VuroMat release version, OS, and architecture
- Minimal reproduction steps or proof-of-concept
- Expected vs. actual isolation boundary behavior (Plane A, Plane B, IFC Broker, HITL, or MailDeck reader)

## Response & Patch SLAs

| Severity | Initial Acknowledgement | Target Patch / Advisory SLA |
|---|---|---|
| Critical / Active Chromium-CEF 0-day / Sandbox Escape / HITL Bypass | <= 12 hours | **<= 48 hours** (delta TUF update) |
| High (Cross-Plane CometJacking / Egress Firewall Bypass) | <= 24 hours | <= 5 business days |
| Medium / Low | <= 72 hours | Next scheduled biweekly release |

## Security Architecture Summary

1. **Rule-of-2 Multi-Process Isolation**: Zero untrusted HTML/DOM/media/MIME parsing runs inside the privileged Browser Kernel process.
2. **Plane B Quarantine (`CompatPane`)**: Legacy Chromium/CEF processes execute inside OS sandboxes (`Seatbelt` / `seccomp-bpf + Landlock` / `AppContainer`) with zero access to OS-Keychain secrets or `ZenMail` OAuth tokens.
3. **CaMeL Dual-LLM & Deterministic IFC Broker**: Untrusted content is separated from tool-capable Planner LLMs; the deterministic broker enforces non-exfiltration across `Untrusted -> SanitizedSchema -> DraftProposal -> HitlSignedWrite` (formally modeled in Lean 4 in `zenkit-labs/vuromat`) plus a per-turn URL/egress taint firewall.
4. **Hardware-Signed HITL**: Sensitive external side effects require a single-use cryptographic `HitlSignedReceipt` (`payload_sha256` + TouchID / Passkey / YubiKey signature).
5. **Signed & Notarized TUF Distribution**: All official binaries are code-signed, notarized, and anchored by Ed25519 TUF transparency metadata published alongside `SHA256SUMS`.
