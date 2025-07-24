#!/usr/bin/env bash

set -e

# Check for required architecture argument
if [ $# -ne 1 ]; then
    echo "Usage: $0 <ARCH>"
    echo "Example: $0 AArch64"
    echo "Will attempt to stop and remove 'multicompiler-container-<ARCH>' and 'multicompiler:<ARCH>'"
    exit 1
fi

ARCH="$1"
CONTAINER_NAME="multicompiler-container-${ARCH}"
IMAGE_NAME="multicompiler:${ARCH}"

echo "Stopping container: ${CONTAINER_NAME} (if running)..."
docker stop "${CONTAINER_NAME}" 2>/dev/null || echo "Container not running."

echo "Removing container: ${CONTAINER_NAME}..."
docker rm "${CONTAINER_NAME}" 2>/dev/null || echo "Container already removed."

echo "Do you also want to remove the image '${IMAGE_NAME}'? [y/N]"
read -r CONFIRM
if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
  echo "Removing image: ${IMAGE_NAME}..."
  docker rmi "${IMAGE_NAME}" || echo "Image not found or already removed."
else
  echo "Skipping image removal."
fi

echo "Done."
