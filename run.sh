#!/usr/bin/env bash

set -e

# Ensure an architecture argument is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <ARCH>"
    echo "Example: $0 AArch64"
    echo "Available images:"
    docker images --format '{{.Repository}}:{{.Tag}}' | grep ^multicompiler:
    exit 1
fi

ARCH=$1
IMAGE="multicompiler:${ARCH}"

# Check if the Docker image exists
if ! docker image inspect "${IMAGE}" > /dev/null 2>&1; then
    echo "Error: Docker image '${IMAGE}' not found."
    exit 2
fi

# Run container interactively, mount workspace
docker run --rm \
  --name "multicompiler-container-${ARCH}" \
  -it -v "$(pwd)/workspace:/workspace" \
  "${IMAGE}"
