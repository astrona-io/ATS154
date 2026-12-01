#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-154-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/report-154-010-03-01
# A new interface, sensor0: a dummy interface, switched off, with a MAC
# address and an IPv4 address that differ in every attempt, so the answers
# must be read from the VM. 02: marks a locally administered MAC address.
mac=$(printf '02:00:%02x:%02x:%02x:%02x' $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256)))
host=$((20 + RANDOM % 230))
sudo ip link del sensor0 2>/dev/null || true
sudo ip link add sensor0 type dummy
sudo ip link set sensor0 address "$mac"
sudo ip address add "192.168.154.$host/24" dev sensor0
sudo ip link set sensor0 down
new_workspace "$workspace"
# Fail the start when the interface is not as the task describes.
[[ "$(ip -br link show sensor0 | awk '{print $2}')" == DOWN ]]
ip -j route show default | grep -q '"dev"'
