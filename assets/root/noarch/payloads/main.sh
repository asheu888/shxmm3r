. /usr/sbin/write_gpt.sh
    load_base_vars
    intdis=$(get_fixed_dst_drive)
	if echo "$intdis" | grep -q '[0-9]$'; then
		intdis_prefix="$intdis"p
	else
		intdis_prefix="$intdis"
	fi
    clear
	echo "Script by con, exploit and script updates made by emery"
	echo "Protowrite: root file write > unpatch Quicksilver > unenrollment"
	echo "This will unenroll your device"
	echo "Continue? (y/N)"
	read -r action
	case "$action" in
		[yY]) : ;;
		*) echo "Abort."; exit 1 ;;
	esac
    checkcurrentstate
}

main
EOF
read -p "would you like to run the skidded protowrite payload?" payload
case "$payload" in
  [yY]) sudo chmod +x protowrite.sh && bash protowrite.sh && rm -rf protowrite.sh ;;
  *) echo "ABORT" && rm -rf protowrite.sh && return 0 ;;
esac
