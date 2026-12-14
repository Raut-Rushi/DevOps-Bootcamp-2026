# Day 32 – Docker Containers Notes

## 1. What is a Docker Container?
A Docker container is an isolated environment used to run an application with its dependencies.

## 2. Run a Container

```bash
docker run hello-world
```

Downloads and runs the Hello World container.

## 3. Interactive Container

```bash
docker run -it ubuntu bash
```

- `-i` – Keeps input open.
- `-t` – Creates a terminal.
- `ubuntu` – Image name.
- `bash` – Starts the Bash shell.

## 4. Commands Inside Ubuntu Container

```bash
cat /etc/os-release
whoami
pwd
ls
```

Expected results:
- `whoami` → root
- `pwd` → /

## 5. Exit Container

```bash
exit
```

Closes the interactive Bash shell.

## 6. Detached Mode

```bash
docker run -d nginx
```

Runs a container in the background.

## 7. Container Lifecycle

- `docker run` – Creates and starts a new container.
- `docker start` – Starts an existing stopped container.
- `docker stop` – Stops a running container.
- `docker restart` – Restarts a container.
- `docker rm` – Removes a stopped container.

## 8. Important Difference

| Command | Purpose |
|---|---|
| docker run | Create and start a container |
| docker start | Start an existing container |
| docker ps | Show running containers |
| docker ps -a | Show all containers |
| docker logs | Display container logs |

## Key Learning
Docker images are templates. Containers are created from images and provide isolated environments to run applications.