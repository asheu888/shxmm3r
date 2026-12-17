#!/bin/bash

[ "$EUID" != 0 ] && echo "Run with sudo" && exit 1
[ -z "$1" ] && echo "Usage: sudo bash $0 /path/to/shim.bin" && exit 1

shim="$1"
KEYDIR="$(dirname "$0")/devkeys"

if [ ! -f "$shim" ]; then
    echo "File $shim not found"
    exit 1
fi

if [ ! -f "$KEYDIR/recovery_kernel.keyblock" ] || [ ! -f "$KEYDIR/recovery_kernel_data_key.vbprivk" ]; then
    echo "Keys not found in $KEYDIR"
    exit 1
fi

cgpt repair "$shim"
loop=$(losetup -fP --show "$shim")
target="${loop}p2"

kernver=$(crossystem tpm_kernver 2>/dev/null || echo 1)
dec=$(( 16#${kernver#0x} ))

futility dump_kernel_config "$target" > /tmp/shim_config.txt
futility vbutil_kernel \
    --repack "$target" \
    --keyblock "$KEYDIR/recovery_kernel.keyblock" \
    --signprivate "$KEYDIR/recovery_kernel_data_key.vbprivk" \
    --config /tmp/shim_config.txt \
    --version "$dec" \
    --oldblob "$target"

rm -f /tmp/shim_config.txt
futility vbutil_kernel --verify "$target" --signpubkey "$KEYDIR/recovery_key.vbpubk"

losetup -d "$loop"
echo "Done."
