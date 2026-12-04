![Git Workflow](hand-notes/D-27-1.jpg)
![Git Workflow](hand-notes/D-27-2.jpg)
![Git Workflow](hand-notes/D-27-3.jpg)
![Git Workflow](hand-notes/D-27-4.jpg)
![Git Workflow](hand-notes/D-27-5.jpg)
![Git Workflow](hand-notes/D-27-6.jpg)

# Day 27: Files and Text Processing Notes

## 1. File Reading Commands

| Command | Purpose |
|---|---|
| `cat` | Display complete file |
| `less` | Read file page by page |
| `head` | Display first 10 lines |
| `tail` | Display last 10 lines |
| `tail -f` | Monitor new log entries |

## 2. grep
Search specific text inside a file.

```bash
grep "ERROR" app.log
grep -i "error" app.log
grep -n "ERROR" app.log
grep -c "ERROR" app.log
```

## 3. cut
Extract specific columns from a file.

```bash
cut -d ',' -f 1 users.txt
cut -d ',' -f 2 users.txt
cut -d ',' -f 2,3 users.txt
```

## 4. sort
Sort file contents.

```bash
sort users.txt
sort -r users.txt
sort -n numbers.txt
```

## 5. awk
Extract and process columns.

```bash
awk -F ',' '{print $1}' users.txt
awk -F ',' '{print $2}' users.txt
awk -F ',' '{print $2, $3}' users.txt
```

## 6. Pipes
A pipe sends the output of one command to another command.

```bash
cat app.log | grep "ERROR"
grep "ERROR" app.log | wc -l
```

## 7. wc
Count lines, words, and characters.

```bash
wc -l app.log
wc -w app.log
wc -c app.log
```

## 8. uniq
Remove adjacent duplicate lines.

```bash
sort users.txt | uniq
```

## Important Points
- `grep` searches text.
- `cut` extracts columns.
- `sort` arranges data.
- `awk` processes columns.
- `|` connects commands.
- `tail -f` monitors logs.

## Real-World DevOps Use
These commands help analyse server logs, identify errors, and troubleshoot application issues.
