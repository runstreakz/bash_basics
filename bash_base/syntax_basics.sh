#!/bin/bash

NAME="Danil"
AGE=27
SCRIPT_DIR=$(pwd)

echo "Name: $NAME"
echo "Age: $AGE"
echo "Directory: $SCRIPT_DIR"

echo "Home directory: $HOME"
echo "Current shell: $SHELL"

echo "Enter your name:"
read USERNAME
echo "Hello, $USERNAME!"

read -p "Enter your age: " USER_AGE
echo "Your age is $USER_AGE"

read -s -p "Enter password: " PASSWORD
echo
echo "Password accepted"
