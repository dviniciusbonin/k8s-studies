#!/bin/bash

URL="http://hello-world.example/"

echo "Starting loading test in $URL"
echo "Enter Ctrl+C to Stop"

while true; do
  for i in {1..1000}; do
    curl -s -o /dev/null "$URL" &
  done

  sleep 0.1
done
