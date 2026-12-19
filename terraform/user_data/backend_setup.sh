#!/bin/bash
set -euxo pipefail
yum update -y
amazon-linux-extras install docker -y
systemctl enable --now docker
usermod -aG docker ec2-user
yum install -y git
mkdir -p /opt/muchtodo
chown ec2-user:ec2-user /opt/muchtodo
