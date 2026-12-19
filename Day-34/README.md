# Day 34 – Dockerfile: Build Your Own Application Image

## Objective

Learn how to create a custom Docker image using a Dockerfile.

## Topics Covered

- Dockerfile
- FROM
- WORKDIR
- COPY
- EXPOSE
- CMD
- Docker image build
- Running a custom container

## Practical Tasks

- [x] Create index.html
- [x] Create Dockerfile
- [x] Build custom image
- [x] Verify image using docker images
- [x] Run custom container
- [x] Access webpage using localhost:8082
- [x] Stop and remove container

## Commands Practised

- `docker build -t my-web-app:v1 .`
- `docker images`
- `docker run -d --name my-web-container -p 8082:80 my-web-app:v1`
- `docker ps`
- `docker logs my-web-container`
- `docker stop my-web-container`
- `docker rm my-web-container`

## Learning Outcome

Learned how to create a Dockerfile and build a custom Docker image for a webpage.

## Environment

- Windows
- WSL 2 – Ubuntu
- Docker Desktop
- VS Code
