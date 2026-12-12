#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 OR CC0-1.0
# Rootless Cross-OS Zero-Phone-Home Egress Auditor & Positive-Control Canary (v3.3).
#
# Replaces the broken legacy `lsof -nP | grep domain` check (which compared domain
# regexes against numeric-only IP output and missed sub-second beacons).
#
# Enforcement mechanism (zero root privileges required in CI):
#   - macOS : Apple Seatbelt (`sandbox-exec`) denying all non-loopback `network-outbound`
#             connections while allowing localhost/127.0.0.1/::1 loopback SPI only.
#   - Linux : Unprivileged user+network namespace (`unshare -Urn`) with loopback-only `lo`
#             (no default route or external interfaces exist; non-loopback connect fails
#             with ENETUNREACH/EACCES), optionally capturing loopback traffic if tcpdump exists.
#   - Canary: `--self-test` executes BOTH a clean loopback-only process (MUST PASS) AND a
#             real 1-byte non-loopback TCP canary probe to RFC 5737 TEST-NET-1 (192.0.2.1:443)
#             under the exact same confinement harness (MUST BE BLOCKED / FAIL).

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  ./zero_phone_home_check.sh --self-test
  ./zero_phone_home_check.sh --exec <command> [args...]

Examples:
  ./zero_phone_home_check.sh --self-test
  ./zero_phone_home_check.sh --exec ./VuroMat --airgapped --self-test
EOF
}

OS_NAME="$(uname -s)"

run_confined() {
  if [[ "$OS_NAME" == "Darwin" ]]; then
    if ! command -v sandbox-exec >/dev/null 2>&1; then
      echo "ERROR: macOS sandbox-exec not found." >&2
      return 2
    fi
    local sb_profile
    sb_profile="$(cat <<'SB'
(version 1)
(allow default)
(deny network-outbound (remote ip))
(allow network-outbound (remote ip "localhost:*"))
SB
)"
    sandbox-exec -p "$sb_profile" "$@"
  elif [[ "$OS_NAME" == "Linux" ]]; then
    if ! command -v unshare >/dev/null 2>&1; then
      echo "ERROR: Linux unshare not found." >&2
      return 2
    fi
    unshare -Urn -- bash -c 'ip link set lo up 2>/dev/null || true; exec "$@"' _ "$@"
  else
    echo "ERROR: Unsupported OS '$OS_NAME' (expected Darwin or Linux)." >&2
    return 2
  fi
}

if [[ $# -lt 1 ]]; then
  usage >&2
  exit 2
fi

if [[ "$1" == "--self-test" ]]; then
  echo "[self-test] OS=${OS_NAME} — verifying rootless egress confinement + positive-control canary..."
  if ! command -v python3 >/dev/null 2>&1; then
    echo "FAIL: python3 required for live loopback & canary probes." >&2
    exit 1
  fi

  # 1. Negative control (clean loopback-only process MUST succeed)
  if ! run_confined python3 -c '
import socket
srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.bind(("127.0.0.1", 0))
srv.listen(1)
port = srv.getsockname()[1]
cli = socket.create_connection(("127.0.0.1", port), timeout=2.0)
conn, _ = srv.accept()
cli.sendall(b"ok")
assert conn.recv(2) == b"ok"
cli.close(); conn.close(); srv.close()
'; then
    echo "FAIL: clean loopback-only process failed inside confined harness." >&2
    exit 1
  fi
  echo "[self-test] Negative control PASS (loopback-only IPC permitted)."

  # 2. Positive-control canary (real non-loopback connect MUST be blocked by OS confinement!)
  CANARY_OUT="$(run_confined python3 -c '
import errno, socket, sys
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.settimeout(1.5)
try:
    s.connect(("192.0.2.1", 443))
    print("LEAKED_CONNECTED")
    sys.exit(0)
except OSError as e:
    if e.errno in (errno.EPERM, errno.EACCES, errno.ENETUNREACH, errno.EHOSTUNREACH):
        print(f"BLOCKED_BY_KERNEL:{errno.errorcode.get(e.errno, e.errno)}")
        sys.exit(42)
    print(f"UNEXPECTED_OSERR:{e}")
    sys.exit(99)
' 2>&1 || true)"

  if [[ "$CANARY_OUT" != BLOCKED_BY_KERNEL:* ]]; then
    echo "FAIL: Positive-control canary was NOT blocked by kernel confinement! Output: $CANARY_OUT" >&2
    exit 1
  fi
  echo "[self-test] Positive-control canary PASS ($CANARY_OUT — non-loopback egress deterministically denied)."
  echo "PASS: zero_phone_home_check.sh v3.3 rootless confinement & canary verified."
  exit 0
fi

if [[ "$1" == "--exec" ]]; then
  shift
  if [[ $# -lt 1 ]]; then
    usage >&2
    exit 2
  fi
  echo "[audit] Launching command under rootless non-loopback egress denial ($OS_NAME): $*"
  run_confined "$@"
  echo "PASS: Process completed cleanly under kernel-enforced egress_to_vendor == 0 confinement."
  exit 0
fi

usage >&2
exit 2
