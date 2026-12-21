# Day 35 - Notes

## 1. What is Port Mapping?
Port mapping connects a port on my computer to a port inside a Docker container.

## 2. Host Port
The port on my computer used to access the application.

## 3. Container Port
The port inside the container where the application runs.

## 4. Docker Port Mapping Syntax

`docker run -d -p HOST_PORT:CONTAINER_PORT IMAGE`

Example:

`docker run -d -p 8085:80 nginx`

## 5. Access Application
If I map port 8085, I can access the application using:

`http://localhost:8085`

## 6. Port Conflict
A port conflict happens when another application or container is already using the same host port.

## 7. Check Running Containers

`docker ps`

## Important
- Host port and container port can be different.
- The `-p` option is used for port mapping.
- Different containers can use different host ports.
- Stop containers when they are no longer needed.