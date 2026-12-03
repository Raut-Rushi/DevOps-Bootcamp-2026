#!/bin/bash

check_tool(){
    if command -v "$1" >/dev/null 2>&1
    then
        echo "$1 is installed"
    else
        echo "$1 is not installed"
    fi
}

tools=("git" "docker" "java" "curl" "xyz")

for tool in "${tools[@]}"
do 
    check_tool "$tool"
done
