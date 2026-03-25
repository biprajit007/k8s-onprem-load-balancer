#!/usr/bin/env bash
set -euo pipefail
grep -R "LoadBalancer\|IPAddressPool\|externalTrafficPolicy" configs
