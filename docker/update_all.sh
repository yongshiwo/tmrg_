#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== Fetching verible ==="
wget https://github.com/chipsalliance/verible/releases/download/v0.0-4019-gc2540abe/verible-v0.0-4019-gc2540abe-linux-static-x86_64.tar.gz
tar xf verible-v0.0-4019-gc2540abe-linux-static-x86_64.tar.gz
mv verible-v0.0-4019-gc2540abe verible

echo "Building and pushing all Docker images..."

echo "=== Ubuntu 18.04 / Python 3.6 ==="
./update_ubuntu1804_py36.sh

echo "=== Ubuntu 20.04 / Python 3.8 ==="
./update_ubuntu2004_py38.sh

echo "=== Ubuntu 22.04 / Python 3.10 ==="
./update_ubuntu2204_py310.sh

echo "=== Ubuntu 24.04 / Python 3.12 ==="
./update_ubuntu2404_py312.sh

echo "=== Arch Linux / Python 3.14 ==="
./update_archlinux_py314.sh

echo "=== Cleanup ==="
rm -rf verible verible-v0.0-4019-gc2540abe-linux-static-x86_64.tar.gz

echo "All images built and pushed successfully!"
