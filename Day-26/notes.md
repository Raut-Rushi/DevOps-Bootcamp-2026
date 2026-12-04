![Git Workflow](hand-notes/D-26-1.jpg)
![Git Workflow](hand-notes/D-26-2.jpg)
![Git Workflow](hand-notes/D-26-3.jpg)
![Git Workflow](hand-notes/D-26-4.jpg)
![Git Workflow](hand-notes/D-26-5.jpg)


# Day 26: Bash Functions and Arrays Notes

## 1. What is a Function?
A function is a block of code that can be reused whenever required.

### Syntax
```bash
greet() {
    echo "Hello!"
}

greet
```

## 2. Function with Arguments
We can pass values to functions using arguments.

```bash
welcome() {
    echo "Hello, $1!"
}

welcome Rushi
```

Output:
```text
Hello, Rushi!
```

## 3. What is an Array?
An array stores multiple values in one variable.

```bash
fruits=("Apple" "Mango" "Banana")
```

## 4. Access Array Elements

```bash
echo "${fruits[0]}"
echo "${fruits[1]}"
echo "${fruits[2]}"
```

Note: Bash array indexing starts from 0.

## 5. Access All Array Elements

```bash
echo "${fruits[@]}"
```

## 6. Loop Through an Array

```bash
for fruit in "${fruits[@]}"
do
    echo "$fruit"
done
```

## 7. Important Points
- Functions make code reusable.
- `$1` represents the first function argument.
- Arrays store multiple values.
- `${array[0]}` accesses the first element.
- `${array[@]}` accesses all elements.
- Loops help process array elements one by one.

## Real-World DevOps Use
Functions and arrays can help automate server checks, tool verification, and repetitive tasks.
