# NXS-Boot-Stick
NXS-Boot-Stick is a small tool for booting NixOS (daily) installation media directly from iso file. Just 'drag&drop' iso file onto NXS-Boot-Stick and after reboot a small menu shows up for further action.
# Features
- NixOS graphical & minimal are bootable (uefi-only)
- Supported ISOs: All NixOS Live Media of 26.05/26.11 series
- Used bootloader grub-2.12 (Debian-13 'grub-efi-amd64-signed') 
- Provide boot menu
- Release 0.4.0 gets a 'ext4' version, with an option for copying ext4 & exfat FS-system drivers from iso (see screenshots)
- Release 0.4.0 'ext4' version includes 'nanoX.iso' (based on http://tinycorelinux.net/) for copying FS-drivers
- After driver have been copied, NixOS-iso files will boot from ext4 & exfat partitions, too. Just add or expand them via gnome-disks or GParted and create 'ISOs' directory...
# Usage
It was build by using tools which are available on every NixOS installation media. I provide an img file for writing to usb/ssd device. I am using 'Gnome-Disk-Utility' for that, there are a lot of tools like Rufus, Ethcher, KDE ISO Image Writer, dd etc. After burning it to your device, you just need to extend second disk partiton with GParted.

1. Get 'NXS-Boot-Stick.xz' release and decompress it.
2. Write it to usb/ssd device (min. of 8GB recommended)
3. Start GParted and if you get warning 'Not all of the space is...', just hit 'Fix' (because the img file is smaller than your usb/ssd device).
4. Resize second partition with GParted. Open GParted, choose 'Resize' option and extend partition (fat32 version only works on fat32 FS-system).
5. Now put NixOS iso files to 'ISOs' directory on data partition and reboot.
6. Note: Release 0.4.0 'ext4'-version works also on ext4/exfat after launching 'Copy FS-driver from ISO'. Additional partitions need an 'ISOs' directory.
# Screenshots
<img width="830" height="540" alt="menu_copy-FS-driver2" src="https://github.com/user-attachments/assets/5b18049f-5df0-41fa-ba13-bc948a0dfc05" />
<img width="830" height="600" alt="grub-emu_NXS-boot-menu3_cut" src="https://github.com/user-attachments/assets/199a0ed4-4305-4c20-a55f-3ca2f04e1426" />
<img width="830" height="540" alt="EFI-drivers1" src="https://github.com/user-attachments/assets/6a18e54a-a645-4caa-b197-5cd2727ffcf6" />
<img width="830" height="600" alt="nixos-boot-menu" src="https://github.com/user-attachments/assets/b46fd84a-8c6d-4dd1-9e2e-98bb26f010ce" />
