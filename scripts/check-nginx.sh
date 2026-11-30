#!/bin/bash
set -eu
case "${1:-}" in dev|prod) ;; *) echo "Usage: bash check-nginx.sh dev|prod"; exit 2;; esac
aws ssm send-command --region us-east-1 --targets "Key=tag:Name,Values=novasphere-$1-web" --document-name AWS-RunShellScript --parameters 'commands=["systemctl is-active nginx","curl -fsS localhost/"]' --query Command.CommandId --output text
