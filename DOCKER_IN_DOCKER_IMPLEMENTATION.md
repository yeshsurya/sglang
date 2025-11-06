# Docker-in-Docker Support - Implementation Summary

## Overview
This document summarizes the changes made to add Docker and Docker Compose support to all lmsysorg/sglang Docker images.

## Problem Statement
Users wanted to run `docker compose up` and other Docker commands inside the lmsysorg/sglang Docker containers. This requires Docker CLI and Docker Compose to be installed in the images.

## Changes Made

### 1. Docker Installation in Dockerfiles
Added Docker CLI and Docker Compose plugin to the following Dockerfiles:
- `docker/Dockerfile` - Main CUDA-based image
- `docker/Dockerfile.rocm` - AMD ROCm-based image  
- `docker/Dockerfile.npu` - Ascend NPU-based image
- `docker/Dockerfile.b300` - NVIDIA B300-specific image
- `docker/Dockerfile.xeon` - Intel Xeon CPU-based image

The installation follows Docker's official installation guide and includes:
- Docker CLI (`docker-ce-cli` package)
- Docker Compose plugin (`docker-compose-plugin` package)
- Required GPG keys and repository setup

### 2. Documentation Updates
Updated `docs/get_started/install.md` with:
- New section explaining Docker-in-Docker usage
- Example command showing how to mount the Docker socket
- Security considerations and best practices

### 3. New Documentation Files
Created:
- `docker/README.md` - Comprehensive guide for Docker-in-Docker usage
- `docker/test_docker_installation.sh` - Test script to verify Docker installation

## Usage

### Running Container with Docker Access
To use Docker commands inside a container, mount the Docker socket:

```bash
docker run -it --rm \
  -v /var/run/docker.sock:/var/run/docker.sock \
  lmsysorg/sglang:latest \
  bash
```

### Inside the Container
Once inside, you can use Docker commands:
```bash
docker ps
docker compose version
docker compose up -d
```

## Testing
To verify the installation in a built image:
```bash
docker run --rm lmsysorg/sglang:latest /bin/bash -c "docker --version && docker compose version"
```

Or use the test script:
```bash
docker run --rm lmsysorg/sglang:latest bash /sgl-workspace/sglang/docker/test_docker_installation.sh
```

## Security Considerations
1. Mounting the Docker socket gives the container full access to the host's Docker daemon
2. Only mount the socket if you trust the container
3. For production, consider using Kubernetes or host-level Docker Compose instead

## Impact
- **Minimal Size Increase**: Docker CLI and Compose plugin add approximately 50-100MB to image size
- **No Breaking Changes**: Existing functionality remains unchanged
- **Backward Compatible**: Images work exactly as before if Docker socket is not mounted

## Files Modified
- docker/Dockerfile
- docker/Dockerfile.rocm
- docker/Dockerfile.npu
- docker/Dockerfile.b300
- docker/Dockerfile.xeon
- docs/get_started/install.md

## Files Added
- docker/README.md
- docker/test_docker_installation.sh

## Notes
- The `Dockerfile.sagemaker` inherits from lmsysorg/sglang:latest, so it automatically gets Docker support
- The `Dockerfile.router` was not modified as it's a specialized lightweight image for the router service only
- All changes follow the existing Dockerfile patterns and best practices
