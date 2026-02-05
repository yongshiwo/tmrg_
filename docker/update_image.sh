#!/bin/bash
# Usage: ./update_image.sh <image_name> <dockerfile> [extra docker build args...]
set -e
IMAGE_NAME=$1
DOCKERFILE=$2
shift 2
docker build --no-cache "$@" \
  -t "gitlab-registry.cern.ch/tmrg/tmrg/${IMAGE_NAME}" \
  -f "${DOCKERFILE}" . && \
docker push "gitlab-registry.cern.ch/tmrg/tmrg/${IMAGE_NAME}"
