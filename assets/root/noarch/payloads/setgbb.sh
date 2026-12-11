colorecho "$purple" "make sure you run disable wp payload first if wp isnt disabled :D"
	colorecho "$purple" "reccomended gbb flags a0b1"
	read -p "enter gbb flags 0x" flags
	/usr/share/vboot/bin/set_gbb_flags.sh 0x${flags}
