#!/bin/bash



read -p "Enter Source Directory: " source_d

if [[ ! -d "$source_d" ]]; then
 echo "source directory provided doesn't exist"  
 exit 1

else
   TIMESTAMP=$(date +%Y-%m-%d_%H-%M)
   mkdir -p backup_$TIMESTAMP
   echo "Backup Directory created:" backup_$TIMESTAMP 
   
   textfiles=$(ls "$source_d"/*.txt 2>/dev/null | wc -l) 
   if [[ $textfiles -eq  0 ]]; then
       echo "No text files"
   else
       echo "commencing backups of text files"
 
       cp "$source_d"/*.txt  backup_$TIMESTAMP
       echo "Backup Complete! Files Backup: $textfiles" 
fi

 fi



