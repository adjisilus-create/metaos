#!/bin/bash
set -ouex pipefail

cp -avf "/ctx/system_files"/. /

sed -i 's/^NAME=.*/NAME="MetaOS"/; s/^PRETTY_NAME=.*/PRETTY_NAME="MetaOS 1.0 (base Bazzite)"/' /usr/lib/os-release || true

dnf5 install -y glibc-langpack-fr langpacks-fr papirus-icon-theme htop
echo 'LANG=fr_FR.UTF-8' > /etc/locale.conf
echo 'KEYMAP=fr' > /etc/vconsole.conf
ln -sf /usr/share/zoneinfo/Africa/Abidjan /etc/localtime

cat > /etc/sysctl.d/99-metaos.conf <<'SYS_EOF'
vm.swappiness = 100
vm.vfs_cache_pressure = 50
vm.dirty_background_ratio = 5
vm.dirty_ratio = 15
kernel.nmi_watchdog = 0
SYS_EOF

mkdir -p /usr/share/backgrounds/metaos
cat > /usr/share/backgrounds/metaos/metaos.svg <<'BG_EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080"><rect width="1920" height="1080" fill="#1b1a26"/><circle cx="1500" cy="300" r="380" fill="#7f77dd" fill-opacity="0.15"/><circle cx="300" cy="900" r="300" fill="#d97757" fill-opacity="0.12"/></svg>
BG_EOF

dnf5 clean all
