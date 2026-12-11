crosdev=$(get_largest_blockdev)
	if [[ "$crosdev" == "" ]]; then
	 colorecho "$yellow" "no chrome os dev device found"
	 return 1
	fi
	colorecho "$purple" "this bypasses the 5 minute wait upon entering developer mode"
    colorecho "$purple" "DETECTED CHROME OS DEVICE: $crosdev"
	read -p "continue? [Y/n]  " touchdevmode
	case "$touchdevmode" in
	[yY]) sleep 0 ;;
	*) echo "ABORT" && return 1 ;;
	esac
	if [[ "$crosdev" == *"mmcblk" ]]; then
	  p="${crosdev}"
	else
	  p="${crosdev}p"
	fi	
	mount "${p}1" /mnt
	touch /mnt/.developer_mode
	umount "${p}1"
	echo "finished"
