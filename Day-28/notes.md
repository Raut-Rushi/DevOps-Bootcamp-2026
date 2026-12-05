![Git Workflow](hand-notes/28-1.jpg)
![Git Workflow](hand-notes/28-2.jpg)
![Git Workflow](hand-notes/28-3.jpg)
![Git Workflow](hand-notes/28-4.jpg)
![Git Workflow](hand-notes/28-5.jpg)

# Day 28: Cron and Environment Variables Notes

## 1. What is Cron?
Cron is a Linux utility used to schedule commands and scripts automatically.

## 2. Crontab Commands

```bash
crontab -l
crontab -e
crontab -r
```

- `crontab -l` – List scheduled tasks.
- `crontab -e` – Edit scheduled tasks.
- `crontab -r` – Remove scheduled tasks.

## 3. Cron Schedule Format

```text
* * * * * command
```

The five fields represent:
1. Minute
2. Hour
3. Day of month
4. Month
5. Day of week

Examples:

```text
* * * * *       Every minute
0 * * * *       Every hour
0 9 * * *       Every day at 9 AM
0 0 * * 0       Every Sunday at midnight
```

## 4. What are Environment Variables?
Environment variables store configuration values that programs can access.

Examples:

```bash
echo "$HOME"
echo "$PATH"
echo "$USER"
```

## 5. Create Variables

```bash
APP_NAME="DevOpsApp"
APP_ENV="production"

echo "$APP_NAME"
echo "$APP_ENV"
```

## 6. Export Variables

```bash
export APP_NAME
export APP_ENV
```

The export command makes variables available to child processes.

## 7. Environment Script

```bash
#!/bin/bash

APP_NAME="DevOpsApp"
APP_ENV="production"

echo "Application: $APP_NAME"
echo "Environment: $APP_ENV"
echo "Current User: $(whoami)"
```

Run:

```bash
bash environment.sh
```

## 8. Important Points
- Cron automates scheduled tasks.
- Crontab stores scheduled commands.
- Environment variables store configuration.
- `export` shares variables with child processes.
- Never upload passwords or secret keys to GitHub.

## Real-World DevOps Use
Cron can schedule backups and health checks. Environment variables help configure applications for development and production.
