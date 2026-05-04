#!/bin/bash

op=$1
a=$2
b=$3

case $op in
  add) echo $((a + b)) ;;
  sub) echo $((a - b)) ;;
  mul) echo $((a * b)) ;;
  div) echo $((a / b)) ;;
esac