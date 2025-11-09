#!/usr/bin/env bash

function ask_guess {
    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
    read guess
}
file_count=$(ls -1 | wc -l)
while true
do
    ask_guess
    if [[ $guess -eq $file_count ]]
    then
        echo "Félicitations ! Correct: $file_count"
        break
    elif [[ $guess -lt $file_count ]]
    then
        echo "$guess Trop bas. Essayez encore."
    else
        echo "$guess Trop haut. Essayez encore."
    fi
done
