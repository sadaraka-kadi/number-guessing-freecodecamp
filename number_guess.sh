#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

#random number function
RANDOM_NUMBER_GAME() {
  SECRET_NUMBER=$(( $RANDOM  % 1000 + 1 ))
  TRIES=1

  echo Guess the secret number between 1 and 1000:
  read GUESS

  while [[ $GUESS -ne $SECRET_NUMBER ]]
  do
    ((TRIES++))

    if [[ ! $GUESS =~ ^[0-9]+$ ]]
    then
      echo That is not an integer, guess again:
    elif [[ $GUESS -gt $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
    else
      echo "It's higher than that, guess again:"
    fi

    read GUESS

  done

    echo You guessed it in $TRIES tries. The secret number was $SECRET_NUMBER. Nice job!
    
    #insert game to database
    INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(user_id, guesses) VALUES('$USER_ID','$TRIES')")
}

#ask for username
echo Enter your username:
read USERNAME

#check for user in database
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z $USER_ID ]]
then
  echo Welcome, $USERNAME! It looks like this is your first time here.
  
  #add new user to database
  INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")

  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

  RANDOM_NUMBER_GAME

else
  #display user info
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id ='$USER_ID'")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id = '$USER_ID'")

  echo Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses.

  RANDOM_NUMBER_GAME
fi
