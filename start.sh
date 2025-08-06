#!/bin/bash 

## ask user to enter name of project
read -p "Enter name of project: " projectname

## ask for where the project should be saved
echo "--------------------------------------------------|"
read -p "Enter project location (e.g. /home/$USER/Documents). 
Location might be created if it does not exist " projectlocation

if [[ -d $projectlocation ]]
then 
    echo "Location found ..."
else 
    echo "Location does not exist .."
    sleep 2 
    echo "Creating it ..."

    mkdir $projectlocation
fi 

cd $projectlocation
echo "--------------------------------------------------|"


django-admin startproject $projectname

cd $projectname

read -p "Enter app name: " appname


django-admin startapp $appname

echo "
QUICK SETTINGS 
----------------
cd into $projectname/$projectname and add the app '$appname' to the settings.py's INSTALLED_APPS list
------------------------------------------------- "

echo "\n"

echo "Project $projectname created successfully!"

cd ..

cd $projectname

python3 manage.py runserver