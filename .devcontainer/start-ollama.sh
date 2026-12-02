#!/usr/bin/env bash
# Starts the local Ollama server if it isn't already running.
set -u
if ! pgrep -x ollama >/dev/null; then
  nohup ollama serve > /tmp/ollama.log 2>&1 &
fi
for _ in $(seq 1 15); do
  if curl -s http://localhost:11434/ >/dev/null; then
    echo "ollama is up (models: $(ollama list | tail -n +2 | wc -l))"
    exit 0
  fi
  sleep 1
done
echo "ollama failed to start; see /tmp/ollama.log" >&2
exit 1
