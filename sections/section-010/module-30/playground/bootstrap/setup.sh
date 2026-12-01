#!/usr/bin/env bash
# Runs inside the playground VM as the astrona user (Your Machine On The Network). astrona copies
# only this file into the VM, so the helper functions are inlined below.
set -euo pipefail
getent passwd student >/dev/null || { printf 'The VM has no student user\n' >&2; exit 1; }

# Helper functions from scripts/ci/lab-files/vm-helpers.sh.
student_home=/home/student

# Run a command as student, with student's HOME.
as_student() {
  sudo -u student -H "$@"
}

# Write standard input to a file that student owns, creating its folders:
# student_file <path> [mode]
student_file() {
  local path="$1" mode="${2:-0644}"
  as_student mkdir -p "$(dirname "$path")"
  as_student tee "$path" >/dev/null
  as_student chmod "$mode" "$path"
}

# Write standard input to a file that root owns: root_file <path> [mode]
root_file() {
  local path="$1" mode="${2:-0644}"
  sudo mkdir -p "$(dirname "$path")"
  sudo tee "$path" >/dev/null
  sudo chmod "$mode" "$path"
}

# --- The playground -------------------------------------------------------
# Two practice interfaces (dummy interfaces, joined to no network) with
# fixed MAC addresses, so the outputs match the module pages: lab0 is on
# with 192.168.154.10/24, lab1 is off with no IP address.
for name in lab0 lab1; do
  sudo ip link del "$name" 2>/dev/null || true
  sudo ip link add "$name" type dummy
done
sudo ip link set lab0 address 02:00:00:00:01:54
sudo ip link set lab1 address 02:00:00:00:02:54
sudo ip address add 192.168.154.10/24 dev lab0
sudo ip link set lab0 up
# Fail the start when the interfaces are not as the pages show.
[[ "$(ip -br link show lab0 | awk '{print $3}')" == 02:00:00:00:01:54 ]]
[[ "$(ip -br link show lab1 | awk '{print $2}')" == DOWN ]]
ip -br addr show lab0 | grep -q 192.168.154.10/24
