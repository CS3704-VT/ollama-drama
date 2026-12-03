# syntax=docker/dockerfile:1
FROM mcr.microsoft.com/devcontainers/python:3.12-bookworm

# Ollama server + CLI (current releases ship .tar.zst only, so install.sh needs zstd)
RUN apt-get update && apt-get install -y --no-install-recommends zstd \
    && curl -fsSL https://ollama.com/install.sh | sh \
    && rm -rf /var/lib/apt/lists/*

# Shared model dir: root pre-pulls at build time; the non-root runtime user
# (vscode) reads the same models.
ENV OLLAMA_MODELS=/ollama-models
RUN mkdir -p /ollama-models && chown vscode:vscode /ollama-models

# Pre-pull models so students need zero downloads at runtime
RUN nohup ollama serve > /tmp/ollama-build.log 2>&1 & \
    until curl -s http://localhost:11434/ >/dev/null 2>&1; do sleep 1; done && \
    ollama pull qwen3:0.6b && \
    ollama pull qwen2.5:0.5b && \
    (pkill -x ollama || true) && \
    chown -R vscode:vscode /ollama-models

# Python deps for the activity
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Default for local `docker run`: start the model server.
# (Codespaces ignores CMD and uses postStartCommand instead.)
CMD ["ollama", "serve"]
