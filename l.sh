UUID=$(blkid -s UUID -o value /dev/sda1)
printf "UUID=%s / ext4 defaults 0 1\n" "$UUID" > /mnt/etc/fstab
mkdir -p /mnt/boot/grub
cat > /mnt/boot/grub/grub.cfg <<EOF
set timeout=5
menuentry "Lunar" {
 linux /boot/linux root=UUID=$UUID rw
 initrd /boot/initrd
}
EOF
for d in dev proc sys run; do mount --bind /$d /mnt/$d; done
chroot /mnt /bin/bash -c 'grub-install --target=i386-pc /dev/sda; passwd root'