
#!/bin/bash

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "Guess the number of files in the current directory."

while true
do
    echo -n "Enter your guess: "
    read guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."

    elif [ "$guess" -eq "$correct" ]
    then
        echo "Congratulations! You guessed correctly!"
        break

    elif [ "$guess" -lt "$correct" ]
    then
        echo "Your guess is too low. Try again!"

    else
        echo "Your guess is too high. Try again!"
    fi
done
