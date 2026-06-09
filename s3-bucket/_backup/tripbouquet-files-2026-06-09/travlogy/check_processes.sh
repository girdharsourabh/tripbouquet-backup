#!/bin/bash

LOG_FILE=/travlogy/logs/process_status.log
NOW=$(date)
EMAILID=vincent@oari.co

FILENAME='bigfiles'
find / -maxdepth 6 -type f -size +1G > $FILENAME
count=`cat bigfiles | wc -l`
FREE=$(free -mt | grep Total | awk '{print $4}')

if [ !$(ps -ef | grep -v grep | grep tomcat | wc -l) > 0 ]
then
        echo $NOW >> $LOG_FILE
        echo "Tomcat has stopped. Starting server using service ..." >> $LOG_FILE
        #bash "/usr/share/tomcat/bin/startup.sh"
        sudo service tomcat start >> $LOG_FILE 2>&1
        echo "---------------------------------------------------------------------------" >> $LOG_FILE
fi

if [ $? -ne 0 ]
then
	$NOW >> $FILENAME
	#echo $NOW >> $LOG_FILE
	#sudo find / -type f -size +1000M -exec ls -lh {} \; >> $LOG_FILE 2>&1 &
	echo "Log files greater than 1GB found on server" >> $LOG_FILE
	echo $FILENAME >> $LOG_FILE
	echo "---------------------------------------------------------------------------" >> $LOG_FILE
fi

if [[ "$FREE" -le 100  ]]; 
then
	echo $NOW >> $LOG_FILE
	echo "CRITICAL WARNING : SYSTEM RUNNING LOW ON MEMORY" >> $LOG_FILE
	echo "free -m " >> $LOG_FILE
	echo "***********************" >> $LOG_FILE
        free -m >> $LOG_FILE 2>&1
	ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head >> $LOG_FILE
	echo "---------------------------------------------------------------------------" >> $LOG_FILE
fi

exit 0
