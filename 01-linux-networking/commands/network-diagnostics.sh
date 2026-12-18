#!/usr/bin/env bash

# Lab 01 - Linux Networking Diagnostics
# Purpose: Collect basic network and infrastructure information.

set -u

echo "=========================================="
echo "       LINUX NETWORK DIAGNOSTICS"
echo "=========================================="
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Kernel: $(uname -r)"
echo

echo "========== 1. NETWORK INTERFACES =========="
ip -br addr
echo

echo "========== 2. IP CONFIGURATION =========="
ip addr
echo

echo "========== 3. ROUTING TABLE =========="
ip route
echo

echo "========== 4. DNS CONFIGURATION =========="
if command -v resolvectl >/dev/null 2>&1; then
    resolvectl status
else
    cat /etc/resolv.conf
fi
echo

echo "========== 5. LISTENING PORTS =========="
ss -tulpn
echo

echo "========== 6. CONNECTIVITY TEST =========="
if ping -c 4 -W 2 1.1.1.1; then
    echo "IP connectivity: OK"
else
    echo "IP connectivity: FAILED"
fi
echo

echo "========== 7. HTTPS TEST =========="

if curl -sS -I --connect-timeout 5 https://aws.amazon.com; then
    echo "HTTPS connectivity: OK"
else
    echo "HTTPS connectivity: FAILED"
fi

echo

echo "=========================================="
echo "       DIAGNOSTICS COMPLETED"
echo "=========================================="
