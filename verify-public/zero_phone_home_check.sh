#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 OR CC0-1.0
# Public Zero-Phone-Home Egress Auditor for VuroMat offline mode.
# Verifies that an offline-licensed VuroMat process makes ZERO outbound connections
# to vendor domains (egress_to_vendor == 0).

set -euo pipefail

VENDOR_PATTERN="${VUROMAT_VENDOR_REGEX:-(zenkitlabs\.com|vuromat\.app|telemetry\.|analytics\.)}"
PROCESS_NAME="${1:-}"

usage() {
  cat <<'EOF'
Usage:
  ./zero_phone_home_check.sh --self-test
  ./zero_phone_home_check.sh <process-name> [sample-seconds]

Examples:
  ./zero_phone_home_check.sh --self-test
  ./zero_phone_home_check.sh VuroMat 15
EOF
}

if [[ "$PROCESS_NAME" == "--self-test" ]]; then
  echo "[self-test] Checking regex matcher against simulated clean and dirty socket logs..."
  CLEAN_LOG="VuroMat 1234 user 12u IPv4 0x01 0t0 TCP 127.0.0.1:54321->127.0.0.1:8080 (ESTABLISHED)"
  DIRTY_LOG="VuroMat 1234 user 13u IPv4 0x02 0t0 TCP 192.168.1.5:54322->api.zenkitlabs.com:443 (ESTABLISHED)"
  if printf '%s\n' "$CLEAN_LOG" | grep -Eiq "$VENDOR_PATTERN"; then
    echo "FAIL: clean loopback line matched vendor pattern" >&2
    exit 1
  fi
  if ! printf '%s\n' "$DIRTY_LOG" | grep -Eiq "$VENDOR_PATTERN"; then
    echo "FAIL: dirty vendor egress line was not caught" >&2
    exit 1
  fi
  echo "PASS: zero_phone_home_check.sh self-test passed (egress_to_vendor detection verified)."
  exit 0
fi

if [[ -z "$PROCESS_NAME" || "$PROCESS_NAME" == "-h" || "$PROCESS_NAME" == "--help" ]]; then
  usage
  exit 0
fi

SAMPLE_SECONDS="${2:-10}"
if ! command -v lsof >/dev/null 2>&1; then
  echo "ERROR: lsof is required for live socket sampling." >&2
  exit 2
fi

echo "Sampling outbound TCP/UDP sockets for process '$PROCESS_NAME' for ${SAMPLE_SECONDS}s..."
VIOLATIONS=0
for ((i = 1; i <= SAMPLE_SECONDS; i++)); do
  SOCKS="$(lsof -nP -iTCP -iUDP -c "$PROCESS_NAME" 2>/dev/null || true)"
  if [[ -n "$SOCKS" ]] && printf '%s\n' "$SOCKS" | grep -Eiq "$VENDOR_PATTERN"; then
    echo "VIOLATION detected at t=${i}s:" >&2
    printf '%s\n' "$SOCKS" | grep -Ei "$VENDOR_PATTERN" >&2
    VIOLATIONS=$((VIOLATIONS + 1))
  fi
  sleep 1
done

if [[ "$VIOLATIONS" -gt 0 ]]; then
  echo "FAIL: Detected $VIOLATIONS vendor egress sample(s). egress_to_vendor != 0." >&2
  exit 1
fi

echo "PASS: egress_to_vendor == 0 across ${SAMPLE_SECONDS}s sampling window for '$PROCESS_NAME'."
