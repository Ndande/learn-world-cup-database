cat games.csv | while IFS=',' read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR == "year" ]]; then
    continue
  fi

  if [[ $1 == "test" ]]
  then
    PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
  else
    PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
  fi

  # Insert winner if not exists
  TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
  if [[ -z $TEAM_ID ]]; then
    $($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
  fi

  # Insert opponent if not exists
  TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
  if [[ -z $TEAM_ID ]]; then
    $($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
  fi

done
# Do not change code above this line. Use the PSQL variable above to query your database.
