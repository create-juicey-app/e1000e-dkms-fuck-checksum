#!/bin/bash

# IF YOUR SEE THIS, YOU'RE CURRENTLY EDITING THE FILE. NOT RUNNING IT.

# 1. Install prerequisites (Requires internet!!!)
sudo pacman -Syu --needed dkms linux-cachyos-headers base-devel

# 2. Extract the fix
sudo tar -xzvf e1000e-fix-juicey.tar.gz -C /usr/src/

# 3. Register with DKMS
sudo dkms add -m e1000e-custom -v 1.0
sudo dkms build -m e1000e-custom -v 1.0
sudo dkms install -m e1000e-custom -v 1.0

# 4. Load the driver
sudo modprobe -r e1000e
sudo modprobe e1000e

echo "fix done; it usually should work in a few seconds."
echo "after that please check if internet works, "
echo "use 'ip addr show' to check ip address, use 'sudo dmesg | grep e1000e | tail -n 20' to get logs."
