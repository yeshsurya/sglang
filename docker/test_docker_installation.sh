#!/bin/bash
# Test script to verify Docker and Docker Compose are installed in the image
# Usage: Run this inside a running container or during image build testing
#   docker run --rm lmsysorg/sglang:latest /bin/bash -c "docker --version && docker compose version"

set -e

echo "Testing Docker CLI installation..."
if command -v docker &> /dev/null; then
    docker --version
    echo "✓ Docker CLI is installed"
else
    echo "✗ Docker CLI is NOT installed"
    exit 1
fi

echo ""
echo "Testing Docker Compose plugin installation..."
if docker compose version &> /dev/null; then
    docker compose version
    echo "✓ Docker Compose plugin is installed"
else
    echo "✗ Docker Compose plugin is NOT installed"
    exit 1
fi

echo ""
echo "All tests passed! Docker and Docker Compose are properly installed."
echo ""
echo "Note: To use Docker inside the container, you need to mount the Docker socket:"
echo "  docker run -v /var/run/docker.sock:/var/run/docker.sock ..."
