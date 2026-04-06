#!/bin/bash

# Simple Docker Desktop control script for macOS

if [ "$1" == "start" ]; then
    echo "Starting Docker Desktop..."
    open --background -a Docker
    echo "Docker is starting, give it a few seconds..."
elif [ "$1" == "stop" ]; then
    echo "Stopping Docker Desktop..."
    osascript -e 'quit app "Docker"'
    echo "Docker Desktop stopped."
elif [ "$1" == "status" ]; then
    if docker info >/dev/null 2>&1; then
        echo "Docker is running."
    else
        echo "Docker is NOT running."
    fi
else
    echo "Usage: $0 {start|stop|status}"
fi

# paste it in ~/ directory of your system 