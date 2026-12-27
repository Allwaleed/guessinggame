#!/usr/bin/env bash

count_files() {
    local count=0 file
    shopt -s dotglob nullglob
    for file in ./*; do
        if [[ -f $file && ! -L $file ]]; then
            ((count++))
        fi
    done
    echo "$count"
}

answer=$(count_files)
echo "How many files are in the current directory?"
while true; do
    printf 'Your guess: '
    read -r guess || exit 1
    if [[ ! $guess =~ ^0*([0-9]+)$ ]]; then
        echo "Enter a whole number, zero or greater."
        continue
    fi
    guess=${BASH_REMATCH[1]}
    if (( ${#guess} > ${#answer} )); then
        echo "Too high! Try again."
    elif (( guess < answer )); then
        echo "Too low! Try again."
    elif (( guess > answer )); then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done
