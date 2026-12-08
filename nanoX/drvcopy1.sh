#!/bin/sh

modprobe exfat

# Parse cmdline
CMDLINE=$(cat /proc/cmdline)

for PARA in $CMDLINE ; do
	case $PARA in
		drvs=*) 
            export DRVS="${PARA#*=}" 
            ;;
		esp=*) 
            export ESP="${PARA#*=}" 
            ;;
		data=*) 
            export DATA="${PARA#*=}" 
            ;;
    esac
done

if [ "$DRVS" != "copy" ]; then
    echo "Parameter drvs= error"
    reboot
	exit 1
fi

UDEVT="udevadm trigger --action=add"
$UDEVT > /dev/null 2>&1

count=0
while ! blkid -U "$ESP" >/dev/null || ! blkid -U "$DATA" >/dev/null; do
    if [ "$count" -ge 5 ]; then
        exit 1
    fi
    $UDEVT > /dev/null 2>&1
    sleep 1
    count=$((count + 1))
done

# mount-point 
mkdir -p /drv/efi /drv/nxs /drv/base /drv/squash
MP1="/drv/efi"
MP2="/drv/nxs"
MP3="/drv/base"
MP4="/drv/squash"

# mount parts
DEV1=$(blkid -U "$ESP")
mount "$DEV1" "$MP1"

#DEV2=$(blkid -U "$DATA")
#mount "$DEV2" "$MP2"

# driver directory
mkdir -p "$MP1"/drivers

setup_part() {
    local NAME DEVICE DEV

	for DEVICE in /sys/block/*/*[0-9]; do
		[ -d "$DEVICE" ] || continue
		NAME="${DEVICE##*/}"
		DEV="/dev/$NAME"
		[ -b "$DEV" ] || continue

        if mount -t auto -o ro $DEV "$MP2" 2>/dev/null; then
            if [ -d ""$MP2"/ISOs" ] ; then
      
                for nxs in "$MP2"/ISOs/nixos-*-x86_64-linux.iso; do
                    [ -f "$nxs" ] || continue
                    mount -o loop "$nxs" "$MP3"
                    mount -o loop "$MP3"/nix-store.squashfs "$MP4"

                    for path in "$MP4"/*-modules/lib/modules/*/kernel/fs/mbcache.ko.xz; do
                        [ -e "$path" ] || continue
                        dir="${path%/kernel/fs/mbcache.ko.xz}"
                        dir="${dir##*/}"

                        mkdir -p "$MP1"/drivers/"$dir"

                        cp -nr "$MP4"/*-modules/lib/modules/"$dir"/kernel/fs/mbcache.ko.xz "$MP1"/drivers/"$dir"
                        cp -nr "$MP4"/*-modules/lib/modules/"$dir"/kernel/fs/ext4/ext4.ko.xz "$MP1"/drivers/"$dir"
                        cp -nr "$MP4"/*-modules/lib/modules/"$dir"/kernel/fs/jbd2/jbd2.ko.xz "$MP1"/drivers/"$dir"
                        cp -nr "$MP4"/*-modules/lib/modules/"$dir"/kernel/lib/crc/crc16.ko.xz "$MP1"/drivers/"$dir"
                        cp -nr "$MP4"/*-modules/lib/modules/"$dir"/kernel/fs/exfat/exfat.ko.xz "$MP1"/drivers/"$dir"
                    done
                    umount "$MP4"
                    umount "$MP3"
                done
                umount -f "$MP2" 2>/dev/null
            fi
        fi
    done
}
setup_part

umount "$MP1" 

reboot
