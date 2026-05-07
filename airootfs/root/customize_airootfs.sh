#!/usr/bin/env bash
set -euo pipefail

# Install BlackArch keyring and set up the repo
curl -O https://blackarch.org/strap.sh
echo "5ea40d49ecd14c2e024deecf90605426db97ea0c strap.sh" | sha1sum -c
chmod +x strap.sh
./strap.sh
rm -f strap.sh

# Create live user with all relevant groups
useradd -m -G wheel,audio,video,storage,optical,wireshark -s /bin/bash jake
passwd -d jake

# Passwordless sudo for wheel group
sed -i 's/# %wheel ALL=(ALL:ALL) NOPASSWD: ALL/%wheel ALL=(ALL:ALL) NOPASSWD: ALL/' /etc/sudoers

# Compile dconf system database
dconf update

# Generate locale
sed -i 's/#en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
locale-gen
