# Day 30: Server Health Check Project Notes

## 1. What is Server Health Monitoring?

Server health monitoring means checking whether a server is working properly.

It includes checking:
- Disk usage
- Memory usage
- System information
- Installed tools

## 2. Script Explanation

### Step 1: Shebang

```bash
#!/bin/bash
```

Tells the system to execute the script using Bash.

### Step 2: Log File Variable

```bash
LOG_FILE="health.log"
```

Stores the name of the log file in a variable.

### Step 3: Logging Function

```bash
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}
```

Explanation:
- `log_message()` creates a reusable function.
- `date` gets the current date and time.
- `$1` receives the message passed to the function.
- `echo` displays the message.
- `tee -a` displays the message and appends it to the log file.

### Step 4: Start Message

```bash
log_message "SERVER HEALTH CHECK STARTED"
```

Calls the function and records the start message.

### Step 5: Current User

```bash
log_message "Current User: $(whoami)"
```

- `whoami` displays the current username.
- `$()` executes a command and inserts its output.

### Step 6: Hostname

```bash
log_message "Hostname: $(hostname)"
```

Displays the system hostname.

### Step 7: Disk Usage

```bash
if command -v df >/dev/null 2>&1; then
    log_message "Disk Usage:"
    df -h | tee -a "$LOG_FILE"
else
    log_message "ERROR: df command not found"
fi
```

Explanation:
- `command -v df` checks whether the `df` command exists.
- `>/dev/null` discards normal output from the check.
- `2>&1` redirects error output to the same destination.
- `df -h` displays disk usage in readable units.
- `tee -a` saves the result in the log file.
- `else` handles the case where the command is unavailable.

### Step 8: Memory Usage

```bash
if command -v free >/dev/null 2>&1; then
    log_message "Memory Usage:"
    free -h | tee -a "$LOG_FILE"
else
    log_message "Memory command not available"
fi
```

Explanation:
- `free -h` displays memory usage in human-readable format.
- The condition checks whether the `free` command is available.
- If unavailable, the script records a message instead.

### Step 9: Git Installation Check

```bash
if command -v git >/dev/null 2>&1; then
    log_message "Git is installed"
else
    log_message "ERROR: Git is not installed"
fi
```

Checks whether Git is installed and available in PATH.

### Step 10: Completion Message

```bash
log_message "SERVER HEALTH CHECK COMPLETED"
```

Records the completion of the health check.

## 3. Important Commands

| Command | Purpose |
|---|---|
| `whoami` | Current user |
| `hostname` | System hostname |
| `date` | Current date and time |
| `df -h` | Disk usage |
| `free -h` | Memory usage on Linux |
| `command -v` | Check command availability |
| `tee -a` | Display and append output |
| `cat` | Read log file |

## 4. How to Run the Project

```bash
bash server-health.sh
```

View the generated log:

```bash
cat health.log
```

## 5. Important Learning

- Bash scripts automate repetitive tasks.
- Functions make code reusable.
- Conditions help handle missing commands.
- Logging records script activities.
- GitHub stores and shares project code.

## 6. Windows Note

Git Bash may not include the Linux `free` command.

Use Ubuntu through WSL to test the complete Linux memory check.

## 7. Real-World DevOps Use

DevOps engineers use monitoring scripts to check server resources, identify problems, and automate routine system checks.
