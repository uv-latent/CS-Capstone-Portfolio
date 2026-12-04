#!/usr/bin/env bash
# Author: Codex, for the DeveloperPortfolio starter.
set -eu
export LC_ALL=C

for tool in lscpu free ps sort head awk; do
  command -v "$tool" >/dev/null || { echo "Missing Linux command: $tool" >&2; exit 1; }
done

printf 'System report | %s | Roll %s | %s\n' "${STUDENT_NAME:-Utkarsh Verma}" "${STUDENT_ROLL:-unset}" "$(date +%F)"
cpu_info=$(lscpu)
awk -F: '/^Model name:/ { sub(/^[[:space:]]+/, "", $2); print "CPU model: " $2 }' <<< "$cpu_info"
topology=$(lscpu -p=SOCKET,CORE)
awk -F, '!/^#/ && !seen[$1 "," $2]++ { count++ } END { print "Physical cores: " count }' <<< "$topology"
memory=$(free -h)
awk '/^Mem:/ { print "Memory total: " $2 "\nMemory used:  " $3 }' <<< "$memory"
printf '\nTop 3 processes by CPU\n%%CPU     PID COMMAND\n'
processes=$(ps -eo pcpu=,pid=,comm=)
sort -k1,1nr <<< "$processes" | head -n 3
printf '\nReport generated successfully.\n'
