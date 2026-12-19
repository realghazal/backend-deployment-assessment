#!/bin/bash
set -euxo pipefail
yum update -y
yum install -y git jq
