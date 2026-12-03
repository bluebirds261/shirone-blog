#!/bin/bash
set -e
echo "=== user ==="; id
sudo -n true || { echo "NO_PASSWORDLESS_SUDO"; exit 1; }
echo "=== cert dir ==="; sudo -n ls -la /etc/x-ui/cert
for f in /etc/x-ui/cert/hy.pem /etc/x-ui/cert/hy.key /etc/x-ui/cert/hy-nodehk.pem /etc/x-ui/cert/hy-nodehk.key; do
  sudo -n test -f "$f" && echo "FOUND $f" || echo "MISSING $f"
done
