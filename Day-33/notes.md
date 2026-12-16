# Day 33 – Docker Images & Registries Notes

## 1. What is a Docker Image?
A Docker image is a read-only template used to create Docker containers.

Examples:
- nginx
- ubuntu
- mysql
- node

## 2. What is Docker Hub?
Docker Hub is a cloud-based registry used to store and share Docker images.

Website: https://hub.docker.com/

## 3. Docker Image Commands

### List images
```bash
docker images
```

### Download an image
```bash
docker pull nginx
docker pull ubuntu
```

### Inspect an image
```bash
docker image inspect nginx
```

### Remove an image
```bash
docker rmi ubuntu
```

## 4. Docker Image Tagging

Tagging gives an image a specific name and version.

Syntax:
```bash
docker tag SOURCE_IMAGE:TAG USERNAME/REPOSITORY:TAG
```

Example:
```bash
docker tag nginx:latest rushi123/nginx-demo:v1
```

Image naming format:
```text
IMAGE_NAME:TAG
```

Examples:
- nginx:latest
- nginx:v1
- ubuntu:22.04
- node:20

Note: `latest` is a tag name. It does not always mean the newest image.

## 5. Docker Login

Authenticate with Docker Hub:

```bash
docker login
```

Follow the authentication instructions.

Never share your Docker Hub password or access token.

## 6. Docker Push

Upload an image to Docker Hub:

```bash
docker push USERNAME/REPOSITORY:TAG
```

Example:
```bash
docker push rushi123/nginx-demo:v1
```

## 7. Docker Pull from Docker Hub

Download a published image:

```bash
docker pull USERNAME/REPOSITORY:TAG
```

Example:
```bash
docker pull rushi123/nginx-demo:v1
```

## 8. Important Differences

| Command | Purpose |
|---|---|
| docker pull | Downloads an image |
| docker push | Uploads an image |
| docker tag | Creates another image tag |
| docker images | Lists local images |
| docker rmi | Removes an image |
| docker image inspect | Displays image details |

## Key Learning
Docker Hub allows developers to publish and share container images. Image tags help identify different versions of an image.