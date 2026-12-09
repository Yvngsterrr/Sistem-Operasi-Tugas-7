#!/bin/bash
. ./confirm.sh

confirm
HASIL=$?

if [ $HASIL -eq 0 ]
then
    echo "Jawaban YES OK"
elif [ $HASIL -eq 1 ]
then
    echo "Jawaban NO"
else
    echo "Jawaban CONTINUE"
fi
