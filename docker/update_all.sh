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
./update_image.sh tmrg_ubuntu1804_py36 tmrg_ubuntu.dockerfile --build-arg UBUNTU_VERSION=18.04

echo "=== Ubuntu 20.04 / Python 3.8 ==="
./update_image.sh tmrg_ubuntu2004_py38 tmrg_ubuntu.dockerfile --build-arg UBUNTU_VERSION=20.04

echo "=== Ubuntu 22.04 / Python 3.10 ==="
./update_image.sh tmrg_ubuntu2204_py310 tmrg_ubuntu.dockerfile --build-arg UBUNTU_VERSION=22.04

echo "=== Ubuntu 24.04 / Python 3.12 ==="
./update_image.sh tmrg_ubuntu2404_py312 tmrg_ubuntu.dockerfile --build-arg UBUNTU_VERSION=24.04

echo "=== Arch Linux / Python 3.14 ==="
./update_image.sh tmrg_archlinux_py314 tmrg_archlinux_py314.dockerfile

echo "=== Cleanup ==="
rm -rf verible verible-v0.0-4019-gc2540abe-linux-static-x86_64.tar.gz

echo "All images built and pushed successfully!"
