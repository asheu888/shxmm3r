echo "INFO: ts is being deleted for shimboot utils in v1"
  read -p "enter partition to pivot" partition
  mount $partition /newroot
  mkdir /newroot
  echo "i aint checking if ts partition is encrypted until v1 bro"
  #bind mount /dev/console to show systemd boot msgs
  # all according to shimboots plant... get it... deltarune refrence... no? ok
  if [ -f "/bin/frecon-lite" ]; then 
    rm -f /dev/console
    touch /dev/console #this has to be a regular file otherwise the system crashes afterwards
    mount -o bind "$TTY1" /dev/console
  fi
  mount
  local base_mounts="/sys /proc /dev"
  for mnt in $base_mounts; do
    # $mnt is a full path (leading '/'), so no '/' joiner
    mkdir -p "/newroot$mnt"
    mount -n -o move "$mnt" "/newroot$mnt"
  done
  echo "switching root and shit"
  mkdir -p /newroot/sh1mmer2
  pivot_root /newroot /newroot/bootloader
  exec /sbin/init
