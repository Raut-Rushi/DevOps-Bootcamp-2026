#!/bin/bash

fruit(){

    fruits=("Mango" "Guava" "Apple" "Orange" "Grapes")

    for fruit in "${fruits[@]}"
    do
        echo "$fruit"
    done
}

fruit