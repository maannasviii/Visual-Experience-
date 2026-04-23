#!/bin/bash

echo "Starting local web server..."

# Check if python3 is installed
if ! command -v python3 &> /dev/null
then
    echo "python3 could not be found. Please install Python 3."
    exit 1
fi

# Start the python HTTP server in the background
python3 -m http.server 8000 &
SERVER_PID=$!

# Give the server a moment to start
sleep 1

# Open the page in the default web browser
open http://localhost:8000/hand-tracking.html

echo "The application is running in your browser."
echo "Press [CTRL+C] to stop the server."

# Wait for the server process so the script doesn't exit immediately
wait $SERVER_PID
