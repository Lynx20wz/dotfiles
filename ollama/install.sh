#!/usr/bin/env bash
# Applies the Ollama systemd drop-in and (re)builds the zeta2.1 model preset.
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
UNIT_DIR="/etc/systemd/system/ollama.service.d"
KEEP_ALIVE_EXPECTED="10m"

SUDO=()
if [[ "$(id -u)" -ne 0 ]]; then
    if ! command -v sudo >/dev/null 2>&1; then
        echo "error: need root for the systemd drop-in and sudo is not available" >&2
        exit 1
    fi
    SUDO=(sudo)
fi

echo "== systemd drop-in =="
"${SUDO[@]}" install -D -m644 "$DOTFILES_DIR/ollama/override.conf" "$UNIT_DIR/override.conf"
"${SUDO[@]}" systemctl daemon-reload
"${SUDO[@]}" systemctl restart ollama

echo "== waiting for the API =="
for _ in {1..40}; do
    if curl -sf --max-time 1 http://127.0.0.1:11434/api/version >/dev/null; then
        break
    fi
    sleep 0.5
done
curl -sf --max-time 2 http://127.0.0.1:11434/api/version >/dev/null || {
    echo "error: ollama API did not come up" >&2
    exit 1
}

echo "== model preset =="
ollama create zeta2.1 -f "$DOTFILES_DIR/ollama/zeta2.1.Modelfile"
ollama show zeta2.1 --parameters

echo "== warm-up =="
curl -s --max-time 300 http://127.0.0.1:11434/api/generate \
    -d '{"model":"zeta2.1","prompt":"def add(a, b):\n","stream":false,"options":{"num_predict":8}}' \
    >/dev/null

echo "== state =="
ollama ps
echo
echo "keep_alive expected: $KEEP_ALIVE_EXPECTED (see UNTIL column above)"
