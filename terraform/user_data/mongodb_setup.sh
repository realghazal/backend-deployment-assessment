#!/bin/bash
set -euxo pipefail
yum update -y
cat >/etc/yum.repos.d/mongodb-org-7.0.repo <<'EOF'
[mongodb-org-7.0]
name=MongoDB Repository
baseurl=https://repo.mongodb.org/yum/amazon/2/mongodb-org/7.0/x86_64/
gpgcheck=1
enabled=1
gpgkey=https://pgp.mongodb.com/server-7.0.asc
EOF
yum install -y mongodb-org
sed -i 's/^  bindIp:.*/  bindIp: 0.0.0.0/' /etc/mongod.conf
systemctl enable --now mongod
systemctl restart mongod
