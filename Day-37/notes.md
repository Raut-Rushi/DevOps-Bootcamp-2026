# Day 37 - Notes

## 1. What is an Environment Variable?
An environment variable is a value used by an application to control its behavior.

Examples:
- APP_ENV=development
- APP_PORT=8080
- DB_HOST=mysql

## 2. Why Use Environment Variables?
- Configure applications without changing code.
- Use different settings for development and production.
- Make applications flexible.

## 3. Docker -e Option
The `-e` option passes an environment variable to a container.

Example:
`docker run -it -e APP_ENV=development ubuntu bash`

## 4. Environment File
An environment file stores multiple environment variables.

Example app.env:
```env
APP_ENV=testing
APP_PORT=9000
APP_NAME=myapp
```

## 5. --env-file
The `--env-file` option passes variables from a file into a container.

Example:
`docker run -it --env-file app.env ubuntu bash`

## 6. Important Points
- Environment variables provide application configuration.
- Docker `-e` passes individual variables.
- Docker `--env-file` passes variables from a file.
- Use `echo $VARIABLE_NAME` to display a variable.
