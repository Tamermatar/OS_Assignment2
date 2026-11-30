#!/bin/bash
# Lab 5, Exercises 2-4: start, stop, pause and resume a background process.
# Run with: make shell-demo   (or: bash process_demo.sh)

set -u

echo "== Exercise 2: start a process in the background =="
sleep 300 &
PID=$!
echo "Started 'sleep 300' in the background, PID = $PID"
echo "--- jobs ---"
jobs

echo
echo "== Exercise 3: find and stop the process =="
echo "--- ps aux | grep sleep ---"
ps aux | grep "[s]leep 300"
kill "$PID"
wait "$PID" 2>/dev/null
echo "Sent SIGTERM with: kill $PID"
echo "--- ps aux | grep sleep (after kill) ---"
ps aux | grep "[s]leep 300" || echo "(no sleep process found - it was stopped)"

echo
echo "== Exercise 4: pause and resume a process =="
sleep 300 &
PID=$!
echo "Started a new 'sleep 300', PID = $PID"
sleep 0.3   # let the shell finish exec()-ing sleep before we signal it
kill -STOP "$PID"
echo "After kill -STOP (state T = stopped):"
ps -o pid,stat,cmd -p "$PID"
kill -CONT "$PID"
echo "After kill -CONT (state S = sleeping, running again):"
ps -o pid,stat,cmd -p "$PID"

# clean up
kill "$PID"
wait "$PID" 2>/dev/null
echo
echo "Cleaned up."
