#!/bin/bash

cd conflict-repo

EXPECTED="Hello from Feature Branch"
ACTUAL=$(cat file.txt)

if [ "$ACTUAL" == "$EXPECTED" ]; then
  echo "✅"
else
  echo "❌"
fi