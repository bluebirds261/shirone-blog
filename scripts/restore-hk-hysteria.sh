#!/bin/bash
echo "=== cert dir ==="
ls -la /etc/x-ui/cert 2>&1 || true
for f in /etc/x-ui/cert/hy.pem /etc/x-ui/cert/hy.key /etc/x-ui/cert/hy-nodehk.pem /etc/x-ui/cert/hy-nodehk.key; do
  if [ -f "$f" ]; then echo "FOUND $f"; else echo "MISSING $f"; fi
done
