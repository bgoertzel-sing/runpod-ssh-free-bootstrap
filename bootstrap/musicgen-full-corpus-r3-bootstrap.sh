#!/usr/bin/env bash
# Provision only; caller launches run-and-report.sh in tmux after this exits 0.
set -euo pipefail

ROOT=/workspace/hdc-musicgen-full-r3
OUT=/workspace/hdc-musicgen-full-r3-results
BUNDLE_URL=https://github.com/bgoertzel-sing/runpod-ssh-free-bootstrap/releases/download/v0.2.0/musicgen-full-corpus-v2-source.tar.gz
BUNDLE_SHA256=e0b544f9d5b2b189103832bd7edf6427d971ff45ca6a46eae70d1663646aebee

mkdir -p "$OUT" "$ROOT/code" "$ROOT/audio"
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq pkg-config libavcodec-dev libavformat-dev libavutil-dev libswresample-dev libavfilter-dev
python3 -m venv /workspace/venv-musicgen
source /workspace/venv-musicgen/bin/activate
python -m pip install --upgrade pip
python -m pip install torch==2.5.1 torchaudio==2.5.1 --index-url https://download.pytorch.org/whl/cu121
python -m pip install --no-deps audiocraft==1.3.0
python -m pip install 'numpy<2' av einops flashy hydra-core hydra_colorlog julius num2words sentencepiece spacy click demucs librosa torchmetrics transformers==4.46.3 xformers==0.0.28.post3 pytest
curl --fail --location --proto '=https' --tlsv1.2 -o /workspace/musicgen-source.tar.gz "$BUNDLE_URL"
echo "$BUNDLE_SHA256  /workspace/musicgen-source.tar.gz" | sha256sum -c -
tar -xzf /workspace/musicgen-source.tar.gz -C "$ROOT/code"
python - <<'PY'
from audiocraft.data.audio_utils import convert_audio
print("AUDIOCRAFT_IMPORT_OK", convert_audio.__module__ + "." + convert_audio.__name__)
PY
echo BOOTSTRAP_DEPS_DONE
