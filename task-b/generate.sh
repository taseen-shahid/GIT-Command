#!/bin/bash

rm -rf bisect-repo
mkdir bisect-repo
cd bisect-repo

git init

cp ../calc.sh .
cp ../test.sh .

git add .
git commit -m "Initial commit"

# good commits
for i in {1..9}
do
  echo "# change $i" >> calc.sh
  git commit -am "Commit $i"
done

# introduce bug
sed -i 's/a \* b/a + b/' calc.sh
git commit -am "Bug introduced"

echo "Now use git bisect"