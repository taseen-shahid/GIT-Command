#!/bin/bash

rm -rf conflict-repo
mkdir conflict-repo
cd conflict-repo

git init

echo "Hello World" > file.txt
git add file.txt
git commit -m "Initial commit"

git checkout -b feature

echo "Hello from Feature Branch" > file.txt
git commit -am "Feature change"

git checkout master

echo "Hello from Main Branch" > file.txt
git commit -am "Main change"

git merge feature

echo "Conflict created. Fix it manually."	