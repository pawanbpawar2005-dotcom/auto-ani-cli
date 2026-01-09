# Source - https://stackoverflow.com/a
# Posted by Dennis Williamson, modified by community. See post 'Timeline' for change history
# Retrieved 2026-01-09, License - CC BY-SA 3.0

#!/bin/bash
source methods.sh
echo "Enter Anime Name:"
read anime_name
cmd=(dialog --title "ANI-CLI" --keep-tite --menu "Select Options:" 22 76 16)

options=(1 "Watch Anime"
         2 "Download Anime"
         3 "Exit"
     )

choices=$("${cmd[@]}" "${options[@]}" 2>&1 >/dev/tty)

for choice in $choices
do
    case $choice in
        1)
            watch "$anime_name"
            ;;
        2)
            download "$anime_name"
            ;;
        3)
            echo "Program Exited"
            ;;
    esac
        
done
