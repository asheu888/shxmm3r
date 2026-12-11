 wipeandmountstate
    mkdir -p "$stateful_mount"/unencrypted
    touch "$stateful_mount"/unencrypted/.default_key_stateful_migration
    vpd -i RW_VPD -s "powerwash_count"="1"
    crossystem disable_dev_request=1
    umount "$stateful_mount"
    echo "Rebooting, please re-run this script after the update finishes. It may update multiple times, you need to wait for all of them to finish"
    sleep 10
    reboot -f
