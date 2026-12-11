crosdev=$(get_largest_blockdev)
     if [[ "$crosdev" == "" ]]; then
      colorecho "$yellow" "no chrome os dev device found"
      return 1
    fi
	if [[ "$crosdev" == *"mmcblk" ]]; then
	 p="${crosdev}"
	else
	 p="${crosdev}p"
	fi	
	colorecho "$purple" "detected cros device $crosdev"
    read -p "this will wipe stateful are you sure about this? [Y/n] " statewipe
    case "$statewipe" in
    [yY]) : ;;
    *) echo "ABORT" && return 1;
    esac
    mkfs.ext4 -F -b 4096 -L H-STATE "${p}1"
    colorecho "$green" "done!"
}
