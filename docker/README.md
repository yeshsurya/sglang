# SGLang Docker Images

This directory contains Dockerfiles for building SGLang images for various platforms.

## Available Dockerfiles

- `Dockerfile` - Main CUDA-based image (for NVIDIA GPUs)
- `Dockerfile.rocm` - AMD ROCm-based image (for AMD GPUs)
- `Dockerfile.npu` - Ascend NPU-based image
- `Dockerfile.b300` - NVIDIA B300-specific image
- `Dockerfile.xeon` - Intel Xeon CPU-based image
- `Dockerfile.router` - Lightweight router-only image
- `Dockerfile.sagemaker` - AWS SageMaker deployment image

## Docker-in-Docker Support

All SGLang images include Docker CLI and Docker Compose, allowing you to run Docker commands inside the container. This is useful for scenarios where you need to:

- Run `docker compose up` inside the container
- Manage containerized services from within SGLang
- Build and test Docker images as part of your workflow

### Using Docker Inside the Container

To enable Docker commands inside the container, you need to mount the Docker socket from your host:

```bash
docker run -it --rm \
  -v /var/run/docker.sock:/var/run/docker.sock \
  lmsysorg/sglang:latest \
  bash
```

Once inside the container, you can use `docker` and `docker compose` commands:

```bash
# Inside the container
docker ps
docker compose version
docker compose up -d
```

### Important Notes

1. **Security Consideration**: Mounting the Docker socket gives the container full access to your Docker daemon. Only do this if you trust the container and understand the security implications.

2. **Permissions**: You may need to ensure the container user has permissions to access the Docker socket. On some systems, you might need to add the container user to the `docker` group on the host.

3. **Docker Daemon**: The container does NOT run its own Docker daemon. It uses the Docker daemon from the host system via the mounted socket.

4. **Alternative Approach**: For production deployments, consider using Kubernetes or Docker Compose on the host instead of Docker-in-Docker.

## Testing Docker Installation

To verify that Docker and Docker Compose are properly installed in an image:

```bash
docker run --rm lmsysorg/sglang:latest /bin/bash -c "docker --version && docker compose version"
```

Or use the provided test script:

```bash
docker run --rm lmsysorg/sglang:latest bash /sgl-workspace/sglang/docker/test_docker_installation.sh
```

## Building Images

See the individual Dockerfiles for build instructions specific to each platform.
