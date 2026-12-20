#!/bin/bash
cd /tmp/claude-0/s/991760004660/scratchpad/rev37
name=$(echo "$1" | tr -c 'A-Za-z0-9_\n' '_')
OMP_NUM_THREADS=1 xvfb-run -a octave --no-gui --quiet --eval "addpath('/tmp/claude-0/s/991760004660/scratchpad/rev37'); $1" > logs/$name.log 2>&1
echo "$(date +%H:%M:%S) exit=$? $1"
