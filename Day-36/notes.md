# Day 36 - Notes

## 1. Persistent Data
Persistent data is data that remains saved even after a container is removed.

## 2. Docker Volume
A Docker volume is storage managed by Docker. It is used to keep container data safe.

## 3. Bind Mount
A bind mount connects a folder from my computer to a folder inside a container.

## 4. Volume vs Bind Mount

| Docker Volume | Bind Mount |
|---|---|
| Managed by Docker | Uses host folder |
| Useful for databases | Useful for development |
| Docker manages storage | User selects folder path |

## 5. Important Points
- Container data may be lost when the container is removed.
- Docker volumes help preserve data.
- Bind mounts allow host and container to share files.
- Multiple containers can use the same volume.
- Volumes are useful for databases and applications.