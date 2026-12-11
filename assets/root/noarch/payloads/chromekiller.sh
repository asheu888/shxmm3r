batterycutoff() {
	colorecho "$red" "cutting off batery"
    if [[ "$batterycutoff" == 1 ]]; then
      crossystem battery_cutoff_request=1 >/dev/null 2>&1 || :
      crossystem battery_cutoff_request=1 >/dev/null 2>&1 || :
    else
      read -p "batterycutoff disabled for debugging!"
    fi
}

clear
	printf "$red"
	echo "CHROME KILLER CREDITS"
	echo "dmd: idea and name"
	echo "evelyn: coding (or as much coding as flashrom -E is)"
    read -p "PRESS ENTER WHEN YOU ARE READY TO PROCEED   "
    clear
    echo "CHROME KILLER WIPES YOUR DEVICES FIRMWARE AND KILLS YOUR CHROMEBOOK"
    echo "THIS WILL KILL YOUR CHROMEBOOK"
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"
    read -p "PRESS ENTER IF YOU CONFIRM   "
    clear
    printf "$red"
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    read -p "PRESS ENTER TO CONFIRM  "	
    clear
    printf "$orange"
    echo "THIS DOES IRREVERSIBLE DAMAGE TO YOUR CHROMEBOOK. DO NOT RUN THIS FOR A JOKE. WE WILL NOT PROVIDE ANY SUPPORT FOR YOUR CHROMEBOOK BEING BRICKED FROM THIS."
    read -p "type I AGREE in all caps to continue  " chromekiller
    if [[ "$chromekiller" != "I AGREE" ]]; then
      return 0
    fi
   read -p "type alr bro we get it in lowercase to continue " chromekiller2
   if [[ "$chromekiller2" != "type alr bro we get it" ]]; then
     return 0
   fi
   echo "alr"
