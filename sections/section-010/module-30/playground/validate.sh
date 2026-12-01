#!/usr/bin/env bash
# Checks that the example state is in place. Grades nothing.
set -euo pipefail
ip -br addr show lab0 | grep -q 192.168.154.10/24
ip link show lab1 >/dev/null
