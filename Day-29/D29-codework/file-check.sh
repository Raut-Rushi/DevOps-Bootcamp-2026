#!/bin/bash

if [ -f "app.log" ]
then
    echo "Log file exists"
else
    echo "ERROR: Log file not found"
    exit 1
fi
