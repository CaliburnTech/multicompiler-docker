#!/usr/bin/env bash

set -e

ARCHS=$(ls Dockerfile.* | sed 's/Dockerfile\.//g')

# Check for required argument
if [ $# -ne 1 ]; then
    echo "Usage: $0 <ARCH>"
    echo "Available architectures: 
${ARCHS}"
    exit 1
fi

ARCH=$1
DOCKERFILE="Dockerfile.${ARCH}"

# Verify Dockerfile exists
if [ ! -f "${DOCKERFILE}" ]; then
    echo "Error: Dockerfile for architecture '${ARCH}' not found!"
    echo "Available Dockerfiles:"
    ls Dockerfile.*
    exit 1
fi

# Build the docker image with a tag that includes the arch
docker build -f "${DOCKERFILE}" -t "multicompiler:${ARCH}" .
