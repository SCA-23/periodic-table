#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align --tuples-only -c"

if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
  exit
fi

ARG="$1"

# mostrar información
display_element_info() {
  INFO=$($PSQL "$1" | xargs)
  
  if [[ -z $INFO ]]; then
    echo "I could not find that element in the database."
    exit
  fi

  while IFS="|" read NAME SYMBOL TYPE MASS MELT BOIL NUMBER; do
    echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
  done <<< "$INFO"
}

if [[ $ARG =~ ^[0-9]+$ ]]; then
  # si argumento es número 
  display_element_info "SELECT name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius, atomic_number FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE atomic_number=$ARG"

elif [[ $ARG =~ ^[A-Z][a-z]?$ ]]; then
  # si argumento es símbolo
  display_element_info "SELECT name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius, atomic_number FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE symbol='$ARG'"

elif [[ $ARG =~ ^[A-Z][a-z]+$ ]]; then
  # si argumento es nombre
  display_element_info "SELECT name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius, atomic_number FROM elements INNER JOIN properties USING (atomic_number) INNER JOIN types USING (type_id) WHERE name='$ARG'"

else
  echo "I could not find that element in the database."
fi


