#task 2
#!/bin/bash
#Luke Gawthorpe G6043212
#script to check if a path exists and whether it is a file or directory
#check input argument
if [ $# -ne 1 ]; then
	#warn user
	echo -e "\nInput Error: One command line argument needed\n"
	#exit script
	exit 1
fi
#save argument 
path="$1"
#check if argument exists as a path
if [ -e "$path" ]; then
	#confirm to user
	echo -e "\n'$path'exists"
#check if path is a file 
	if [ -f "$path" ]; then
		#confirm it is a file
		echo -e "'$path' is regular file"
		#display permisions
		echo -e "File Permissions:"
		ls -l "$path"
#check if path is a directory
	elif [ -d "$path" ]; then
		#confirm it is a directory
		echo -e "'$path' is a directory"
	fi
else
	#warn user
	echo -e "\n'$path' does not exist\n"
fi
