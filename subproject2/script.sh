#!/bin/bash
echo "User: $(whoami)"
echo "Date: $(date)"
echo "Files here: $(ls -1 | wc -l)"
echo "Current dir: $(pwd)"
