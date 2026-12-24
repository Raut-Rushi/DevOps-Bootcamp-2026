# Day 37 - Docker Commands

## 1. Run Container with Environment Variable

```bash
docker run -it -e APP_ENV=development ubuntu bash
```

Runs Ubuntu interactively and sets APP_ENV to development.

## 2. Run Container with Multiple Variables

```bash
docker run -it --name day37-container \
-e APP_ENV=development \
-e APP_PORT=8080 \
-e USER_NAME=rushi \
ubuntu bash
```

Runs a container with three environment variables.

## 3. Display Environment Variable

```bash
echo $APP_ENV
```

Displays the value of APP_ENV.

```bash
echo $APP_PORT
```

Displays the value of APP_PORT.

```bash
echo $USER_NAME
```

Displays the value of USER_NAME.

## 4. Display All Environment Variables

```bash
env
```

Displays all environment variables available inside the container.

## 5. Create Working Directory

```bash
mkdir -p ~/day37
```

Creates the day37 directory in the home directory.

## 6. Navigate to Directory

```bash
cd ~/day37
```

Moves into the day37 directory.

## 7. Create Environment File

```bash
nano app.env
```

Creates or opens the app.env file using the nano editor.

## 8. Run Container Using Environment File

```bash
docker run -it --name day37-envfile --env-file app.env ubuntu bash
```

Runs Ubuntu and loads environment variables from app.env.

## 9. Exit Container

```bash
exit
```

Exits the interactive container shell.

## 10. Remove Container

```bash
docker rm day37-container
```

Removes the stopped day37-container.

```bash
docker rm day37-envfile
```

Removes the stopped day37-envfile container.

## Important Syntax

```bash
-e KEY=VALUE
```

Passes a single environment variable.

```bash
--env-file app.env
```

Loads environment variables from a file.