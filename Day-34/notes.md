# Day 34 – Dockerfile Notes

## 1. What is a Dockerfile?
A Dockerfile is a text file containing instructions to build a Docker image.

## 2. Important Instructions

| Instruction | Purpose |
|---|---|
| FROM | Selects base image |
| WORKDIR | Sets working directory |
| COPY | Copies files into image |
| RUN | Executes commands during build |
| EXPOSE | Documents container port |
| CMD | Starts the default command |

## 3. Example Dockerfile

```dockerfile
FROM nginx:alpine

WORKDIR /usr/share/nginx/html

COPY index.html .

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

## 4. Build Docker Image

```bash
docker build -t my-web-app:v1 .
```

- `-t` assigns image name and tag.
- `.` means current directory is the build context.

## 5. Run Container

```bash
docker run -d --name my-web-container -p 8082:80 my-web-app:v1
```

Open in browser:

http://localhost:8082

## 6. Container Management

```bash
docker ps
docker logs my-web-container
docker stop my-web-container
docker rm my-web-container
```

## Key Learning
A Dockerfile helps create a custom image containing the application and required configuration.