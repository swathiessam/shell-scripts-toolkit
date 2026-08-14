#!/usr/bin/env bash

set -euo pipefail

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

echo "=========================="
echo "   SYSTEM HEALTH CHECK"
echo "=========================="

echo
echo "Hostname         : $(hostname)"
echo "Current User     : $(id -un)"

OS_NAME="Unknown"

if [[ -f /etc/os-release ]]; then
     source /etc/os-release
     OS_NAME="${PRETTY_NAME:-Unknown}"
else
    OS_NAME="Non-Linux or unsupported environment"
fi

echo "Operating System : $OS_NAME"
echo "Kernel           : $(uname -r)"
echo "Date             : $(date '+%Y-%m-%d')"
echo "Time             : $(date '+%H:%M:%S')"

if command_exists uptime; then
   echo "Uptime          : $(uptime -p 2>/dev/null || uptime)"
else
   echo "Uptime          : Not available on this system"
fi

echo
echo "=========================="
