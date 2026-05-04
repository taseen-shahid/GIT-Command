#!/bin/bash

EXPECTED=2
ACTUAL=$(grep -c "ERROR" output.log)

if [ "$ACTUAL" -eq "$EXPECTED" ]; then
  echo "✅"
else
  echo "❌"
fi