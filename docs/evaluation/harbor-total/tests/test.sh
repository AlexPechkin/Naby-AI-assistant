#!/bin/sh
set -eu
mkdir -p /logs/verifier
python /tests/verify.py /app/total.txt /logs/verifier/reward.txt
