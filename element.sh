#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

ARGUMENT(){
  if [[ $1 ]]
  then
    #check the type of argument
    if [[ $1 =~ [0-9] ]]
    then
      ATOMIC_NUMBER=$1
      ELEMENT_INFO=$($PSQL "select atomic_number, symbol, name, type, atomic_mass, melting_point_celsius,boiling_point_celsius from elements as e join properties as p using(atomic_number) join types as t using(type_id) where e.atomic_number=$ATOMIC_NUMBER;")
    elif [[ $1 =~ ^[A-Z]?[A-Za-z]?$ ]]
    then
      SYMBOL=$1
      ELEMENT_INFO=$($PSQL "select atomic_number, symbol, name, type, atomic_mass, melting_point_celsius,boiling_point_celsius from elements as e join properties as p using(atomic_number) join types as t using(type_id) where e.symbol='$SYMBOL';")
    else
      NAME=$1
      ELEMENT_INFO=$($PSQL "select atomic_number, symbol, name, type, atomic_mass, melting_point_celsius,boiling_point_celsius from elements as e join properties as p using(atomic_number) join types as t using(type_id) where e.name='$NAME';")
    fi

    echo $ELEMENT_INFO | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT
    do
      if [[ -z $ELEMENT_INFO ]]
      then
        echo "I could not find that element in the database."
      else
        echo -e "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
      fi 
    done
  else
    echo -e "Please provide an element as an argument."
  fi
}
ARGUMENT $1