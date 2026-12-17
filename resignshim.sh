#!/bin/bash

[ "$EUID" != 0 ] && echo "Run with sudo" && exit 1
[ -z "$1" ] && echo "Usage: sudo bash $0 /path/to/shim.bin [min_kernver]" && exit 1

shim="$1"
min_ver="${2:-65550}"
KEYDIR="$(dirname "$0")/devkeys"

[ ! -f "$shim" ] && echo "File $shim not found" && exit 1
[ ! -f "$KEYDIR/recovery_kernel.keyblock" ] && echo "Keys not found in $KEYDIR" && exit 1

cgpt repair "$shim"
loop=$(losetup -fP --show "$shim")
target="${loop}p2"

if command -v crossystem &>/dev/null; then
    kernver=$(crossystem tpm_kernver 2>/dev/null || echo 1)
    dec=$(( 16#${kernver#0x} ))
else
    stock_ver=$(futility vbutil_kernel --verify "$target" 2>/dev/null | awk '/Kernel version:/ {print $3}')
    stock_ver=${stock_ver:-1}
    dec=$(( stock_ver > min_ver ? stock_ver : min_ver ))
fi

echo "Signing with kernel version: $dec"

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
