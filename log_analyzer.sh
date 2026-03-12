#!/bin/bash

echo "Log analyzer"

echo "###############"
echo "Top 5 IP addresses with the most requests : "

gawk '{print $1}' nginx-access.log | sort | uniq -c | sort -nr | head -n 5 | gawk '{printf "%s - %d\n",$2,$1}'



echo "Top 5 Requested Paths : "
gawk '{print $7}' nginx-access.log | sort| uniq -c | sort -nr | head -n 5 | gawk '{print $2 ,$1}'

echo "Top 5 Status codes with most requests:"
gawk '{print $9}' nginx-access.log | sort | uniq -c | sort -nr | head -n 5 | gawk '{print $2 ,$1}'

echo "Top 5 User agents"
gawk -F\" '{print $6}' nginx-access.log | sort | uniq -c | sort -nr | gawk '{printf "%s - %d\n",$2,$1}' | head -n 5

