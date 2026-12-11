echo "Checking current state..."
    vpdoutput=$(vpd -i RW_VPD -g "powerwash_count" 2>/dev/null)
    if [ "$vpdoutput" = "1" ]; then
        echo "Starting Part 2"
        part2
    else
        echo "Starting Part 1"
        part1
    fi
