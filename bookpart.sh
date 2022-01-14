#!/bin/bash
#echo > part.tex
sed -i '' -e '/markdownInput/d' book.tex
for f in *.txt 
    do
        echo \\markdownInput{$f} >> part.tex
    done
