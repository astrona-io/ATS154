#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-154-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/report-154-010-03-01
sudo ip link set sensor0 up
mac=$(ip -j link show sensor0 | python3 -c 'import json, sys; print(json.load(sys.stdin)[0]["address"])')
ipv4=$(ip -j -4 addr show sensor0 | python3 -c 'import json, sys; print(json.load(sys.stdin)[0]["addr_info"][0]["local"])')
default=$(ip -j route show default | python3 -c 'import json, sys; print(json.load(sys.stdin)[0]["dev"])')
student_file "$workspace/report.txt" <<REPORT
mac=$mac
ipv4=$ipv4
default=$default
REPORT
