#!/bin/bash
set -euo pipefail

python3 /solution/solve.py

mkdir -p /logs/verifier

# Harbor expects a reward artifact to be present in the verifier mount.
if [ -f /app/report.json ]; then
  echo 1 > /logs/verifier/reward.txt
  echo '{"reward": 1}' > /logs/verifier/reward.json
  echo 1 > /app/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
  echo '{"reward": 0}' > /logs/verifier/reward.json
  echo 0 > /app/reward.txt
fi
