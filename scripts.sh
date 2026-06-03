#!/usr/bin/env bash
# Download MT model files into app/src/main/assets/models/mt/
# Run once after cloning. Model files are gitignored (too large to commit).
#
# Usage:
#   bash scripts/setup-models.sh
#
# To use a different release tag:
#   MODEL_TAG=v2.0-models bash scripts/setup-models.sh

set -euo pipefail

# --- Configuration -----------------------------------------------------------
# TODO: Update REPO and MODEL_TAG after you publish the GitHub Release
REPO="abcdefya/mt-quantized-onnx"
MODEL_TAG="${MODEL_TAG:-v1.0-models}"
BASE_URL="https://github.com/${REPO}/releases/download/${MODEL_TAG}"

ASSETS_DIR="$(cd "$(dirname "$0")/.." && pwd)/app/src/main/assets/models/mt"
# -----------------------------------------------------------------------------

download_if_missing() {
    local dest_path="$1"
    local url="$2"
    local filename
    filename="$(basename "$dest_path")"

    if [ -f "$dest_path" ]; then
        echo "✓ $filename already exists, skipping."
    else
        echo "Downloading $filename..."
        curl -L --progress-bar "$url" -o "$dest_path"
        echo "✓ Done: $dest_path"
    fi
}

# en_vi model
EN_VI_DIR="$ASSETS_DIR/en_vi"
mkdir -p "$EN_VI_DIR"
download_if_missing "$EN_VI_DIR/encoder_model.onnx" "$BASE_URL/en_vi_encoder_model.onnx"
download_if_missing "$EN_VI_DIR/decoder_model.onnx" "$BASE_URL/en_vi_decoder_model.onnx"
download_if_missing "$EN_VI_DIR/vocab.json"         "$BASE_URL/en_vi_vocab.json"
download_if_missing "$EN_VI_DIR/config.json"        "$BASE_URL/en_vi_config.json"

# vi_en model
VI_EN_DIR="$ASSETS_DIR/vi_en"
mkdir -p "$VI_EN_DIR"
download_if_missing "$VI_EN_DIR/encoder_model.onnx" "$BASE_URL/vi_en_encoder_model.onnx"
download_if_missing "$VI_EN_DIR/decoder_model.onnx" "$BASE_URL/vi_en_decoder_model.onnx"
download_if_missing "$VI_EN_DIR/vocab.json"         "$BASE_URL/vi_en_vocab.json"
download_if_missing "$VI_EN_DIR/config.json"        "$BASE_URL/vi_en_config.json"

echo ""
echo "All models ready in $ASSETS_DIR"
