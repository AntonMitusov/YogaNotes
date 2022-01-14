#!/bin/bash
i="0"
for f in *.txt
    do
        f1=$(head -n1 "$f") 
        #f1=${f1//#/}

        # Убираем пробелы в начале
        f1=`echo $f1 | sed "s/[^[:print:]]//g"` 
        f1=`echo $f1 | sed "s/[^[:alnum:][:space:]]//g"` 
        f1=`echo $f1 | sed "s/ *g//"` 
        f1=`echo $f1 | sed "s/ *$//"` 

        f1=$(printf "%02d " $i)$f1
        f1=${f1// /-}
        f1="$f1.txt"
        mv -n "$f" "$f1"
        i=$((i+1))
    done
