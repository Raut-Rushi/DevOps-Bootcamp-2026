# Day 35 - Container Ports, Networking & Port Mapping

## What I Learned
- Understand host ports and container ports.
- Learn Docker port mapping using `-p`.
- Access applications running inside containers.
- Run containers on different host ports.
- Check running containers using `docker ps`.
- Understand port conflict errors.

## Practical Tasks
- [x] Understand host port and container port.
- [x] Run my-web-app on port 8085.
- [x] Access my-web-app using localhost:8085.
- [x] Run Nginx on port 8086.
- [x] Access Nginx using localhost:8086.
- [x] Check containers using docker ps.
- [x] Understand port conflict errors.
- [x] Stop and remove containers.

## What I Practiced
Docker port mapping:

`-p HOST_PORT:CONTAINER_PORT`

Example:

`-p 8085:80`

This maps host port 8085 to container port 80.

## Day 35 Status
Completed