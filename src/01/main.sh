#!/bin/bash

if [[ $1  =~  ^[0-9]+$ ]]; then
    echo "invalid input"
else
    echo "$1"
fi