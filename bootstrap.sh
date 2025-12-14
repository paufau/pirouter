# Update libs
sudo apt-get update
sudo apt-get full-upgrade -y
sudo dpkg --configure -a

# Install wlan1 firmware
cd /lib/firmware
sudo wget -o - -q https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/intel/iwlwifi/iwlwifi-ty-a0-gf-a0-89.ucode
sudo wget -o - -q https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/intel/iwlwifi/iwlwifi-ty-a0-gf-a0.pnvm
sudo apt install firmware-iwlwifi
sudo modprobe iwlwifi

