#!/usr/bin/env bash
set -euo pipefail
curl -fsS --max-time 4 http://127.0.0.1:80/healthz | grep '^OK$' >/dev/null
