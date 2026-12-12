# Day 31 – Docker Fundamentals

## 1. What is Docker?
Docker is a containerization platform used to package and run applications in isolated environments.

## 2. Important Concepts

**Docker Image**
- A read-only template.
- Contains application code and dependencies.
- Example: `nginx`

**Docker Container**
- A running instance of an image.
- Runs applications in an isolated environment.

**Docker Hub**
- An online registry for storing and downloading Docker images.

## 3. Docker Architecture

1. Docker Client – Accepts Docker commands.
2. Docker Daemon – Manages images and containers.
3. Docker Registry – Stores Docker images.

## 4. Image vs Container

| Image | Container |
|---|---|
| Template | Running instance |
| Read-only | Has a writable layer |
| Creates containers | Runs applications |

Example: Image = Recipe, Container = Prepared dish.

## 5. Docker Command Explanation

- `docker pull` – Downloads an image.
- `docker images` – Lists downloaded images.
- `docker run` – Creates and starts a container.
- `docker ps` – Lists running containers.
- `docker stop` – Stops a container.
- `docker rm` – Removes a container.

## 6. Port Mapping

Example:

`-p 8080:80`

- 8080 – Host port.
- 80 – Container port.

We can access the application using `http://localhost:8080`.

## 7. What I Learned

- Docker fundamentals.
- Images and containers.
- Docker architecture.
- Docker Hub.
- Running an Nginx container.
- Port mapping and container management.