#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align --tuples-only -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Si el argumento es un número
if [[ $1 =~ ^[0-9]+$ ]]
then
  INFO=$($PSQL "SELECT name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE atomic_number=$1")
  if [[ -z $INFO ]]
  then
    echo "I could not find that element in the database."
  else
    echo $INFO | while IFS="|" read NAME SYMBOL TYPE MASS MELT BOIL
    do
      echo "The element with atomic number $1 is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    done
  fi
# Si el argumento es un símbolo
elif [[ $1 =~ ^[A-Z][a-z]?$ ]] 
then
  INFO=$($PSQL "SELECT name, atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE symbol='$1'")
  if [[ -z $INFO ]]
  then
    echo "I could not find that element in the database."
  else
    echo $INFO | while IFS="|" read NAME NUMBER TYPE MASS MELT BOIL
    do
      echo "The element with atomic number $NUMBER is $NAME ($1). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    done
  fi
# Si el argumento es un nombre
elif [[ $1 =~ ^[A-Z][a-z]+$ ]]
then
  INFO=$($PSQL "SELECT symbol, atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE name='$1'")
  if [[ -z $INFO ]]
  then
    echo "I could not find that element in the database."
  else
    echo $INFO | while IFS="|" read SYMBOL NUMBER TYPE MASS MELT BOIL
    do
      echo "The element with atomic number $NUMBER is $1 ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $1 has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    done
  fi
fi

