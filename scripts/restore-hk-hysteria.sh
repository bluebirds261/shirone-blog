#!/bin/bash
set -e
echo "=== restore HK Hysteria2 old cert/SNI ==="
test -f /etc/x-ui/cert/hy.pem
test -f /etc/x-ui/cert/hy.key
systemctl stop x-ui
cp /etc/x-ui/x-ui.db /root/backup/x-ui.db.bak-restore-hysteria
python3 - <<'PY'
import sqlite3,json
p='/etc/x-ui/x-ui.db'
con=sqlite3.connect(p); cur=con.cursor()
row=cur.execute("select stream_settings from inbounds where id=3").fetchone()
d=json.loads(row[0])
d.setdefault('tlsSettings',{})['serverName']='node.21260993.xyz'
d['tlsSettings']['certificates']=[{'certificateFile':'/etc/x-ui/cert/hy.pem','keyFile':'/etc/x-ui/cert/hy.key'}]
cur.execute("update inbounds set stream_settings=? where id=3",(json.dumps(d,ensure_ascii=False),))
con.commit(); con.close(); print('hk hysteria restored')
PY
systemctl start x-ui
sleep 3
systemctl is-active x-ui
openssl x509 -in /etc/x-ui/cert/hy.pem -noout -subject -ext subjectAltName | head -3
