![Git Workflow](hand-notes/29-1.jpg)
![Git Workflow](hand-notes/29-2.jpg)
![Git Workflow](hand-notes/29-3.jpg)
![Git Workflow](hand-notes/29-4.jpg)
![Git Workflow](hand-notes/29-5.jpg)
![Git Workflow](hand-notes/29-6.jpg)

# Day 29: Notes

## 1. Logging
Logging records script activities with date and time.

```bash
echo "$(date '+%Y-%m-%d %H:%M:%S') - Script started"
```

## 2. Error Handling

```bash
if [ -f "app.log" ]
then
    echo "File exists"
else
    echo "File not found"
    exit 1
fi
```

## 3. Exit Codes

```bash
echo $?
```

- `0` = Success
- Non-zero = Failure

## 4. Output Redirection

```bash
echo "Started" > app.log
echo "Running" >> app.log
ls missing-folder 2> error.log
```

- `>` overwrites a file.
- `>>` appends to a file.
- `2>` redirects error output.

## 5. Debugging

```bash
bash -x logging.sh
```

Displays commands while the script executes.

## 6. Logging with tee

```bash
echo "Health check started" | tee -a health.log
```

Displays output and appends it to a log file.

## 7. Important Concepts
- Logging = Recording activities.
- Error handling = Detecting failures.
- Debugging = Finding problems.
- Exit code = Command execution status.
