#!/usr/bin/env bash
set -u
cd "$(dirname "$0")"
export PYTHONUNBUFFERED=1
export INITIAL_SYMBOLS="${INITIAL_SYMBOLS:-ETH,BTC,ZEC,SOL,HYPE}"

while true; do
  echo "[$(date '+%H:%M:%S')] Starting bot.py..."
  python3 -m py_compile bot.py && python3 bot.py
  code=$?
  echo "[$(date '+%H:%M:%S')] Bot exited with code ${code}. Restarting in 3s..."
  sleep 3
done
