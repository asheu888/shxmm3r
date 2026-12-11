vgchange -ay
    volgroup=$(vgscan | grep "Found volume group" | awk '{print $4}' | tr -d '"')
	if [ -b "/dev/$volgroup/unencrypted" ]; then
		echo "found volume group: $volgroup"
		mkdir "$stateful_mount"
		mkfs.ext4 -F /dev/$volgroup/unencrypted
        mount /dev/$volgroup/unencrypted "$stateful_mount"
	else
		echo "lvm fail, falling back on p1"
		mkfs.ext4 -F "$intdis_prefix"1 || fail "no stateful could be found/wiped"
        mount "$intdis_prefix"1 "$stateful_mount"
	fi
