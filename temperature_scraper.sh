#! /bin/bash

#Assign time zone and city

TZ="Asia/Ashgabat"
city="Ashgabat"

#Obtain the weather report for the selected city and write the contents into a file 
curl -s wttr.in/$city?T --output weather_report

year=$(TZ=$TZ date -u +%Y)
month=$(TZ=$TZ date +%m)
day=$(TZ=$TZ date +%d)

#Scrape the desired part and put it into a file
grep -o -P "[+-]?[0-9]+(\([+-]?[0-9]+\))? *\xC2\xB0C" weather_report | cut -d "(" -f1  > temp_clean.txt
 
current_temp="$(sed -n "1p" temp_clean.txt)"
tomorrow_temp="$(sed -n "7p" temp_clean.txt)"
echo $current_temp
echo $tomorrow_temp

report=$(echo -e "$year\t$month\t$day\t$current_temp\t$tomorrow_temp")
echo $report
