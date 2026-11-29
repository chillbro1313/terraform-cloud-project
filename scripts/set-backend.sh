#!/bin/bash
# Usage: ./scripts/set-backend.sh <state-bucket-name>
set -e
[ -z "$1" ] && { echo "Usage: $0 <bucket>"; exit 1; }
sed -i.bak "s/REPLACE_WITH_YOUR_BUCKET/$1/" environments/*/main.tf
rm -f environments/*/main.tf.bak
echo "Backend bucket set to $1"
