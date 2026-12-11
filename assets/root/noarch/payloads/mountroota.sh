crosdev=$(get_largest_blockdev)
    if [[ "$crosdev" == *"mmcblk" ]]; then
         p="${crosdev}"
    else
         p="${crosdev}p"
    fi	
	mount -o ro ${p}3 /mnt/roota
