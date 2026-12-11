mkdir "$metadata"
    mount "$intdis_prefix"11 "$metadata"
    chattr -i "$metadata"/preseeder.proto
    rm -f "$metadata"/preseeder.proto
    proto_gaming | tee "$metadata"/preseeder.proto
    chattr +i "$metadata"/preseeder.proto
    sync
    umount "$metadata"
    sync
    vpd -i RW_VPD -d "powerwash_count"
    crossystem disable_dev_request=1
    echo "Go through setup, you will be unenrolled"
    sleep 5
    reboot -f
