#!/bin/bash

cd bisect-repo

git log --oneline | grep "Bug introduced" > /dev/null

if [ $? -eq 0 ]; then
  echo "✅"
else
  echo "❌"
fi