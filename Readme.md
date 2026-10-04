# Linux Kernel Programming
Following this book to learn about Linux Kernel Programming: https://www.packtpub.com/en-ec/product/linux-kernel-programming-9781803232225

## Building basics
The Dockerfile containers the ingredients needed to build the kernel.
Build and run container with: 
```
docker build -t linux-builder .
docker run -it -v /data/work:/work linux-builder:latest bash
```
The original linux source tree is massive (1.4 GB). `backup` directory contains the important files needed to restore the kernel from scrach if (or when) things go south.

## Notes
Raspberry pi build notes from: https://www.raspberrypi.com/documentation/computers/linux_kernel.html
```
cd linux
KERNEL=kernel_2712
make ARCH=arm64 bcm2712_defconfig
make ARCH=arm64 menuconfig
make -j16 ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- all
make -j16 ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- modules_prepare
```
After building the Raspberry-pi kernel, this is how to load it on an existing Rpi board.
These are the files we need to copy:
```
# First build out of tree modules and install in a temp directory
make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- INSTALL_MOD_PATH=/tmp/pi-modules modules_install
# Copy these modules on raspberry pi
cp -R /tmp/pi-modules/lib/modules/ /lib/modules/ #destination is in rpi
```
Copy the linux image
```
# Obviously back up the old kernel_2712.img first
cp PATH_TO_LINUX/arch/arm64/boot/Image.gz /boot/firmware/kernel_2712.img #destination is in rpi
```
Copy device trees and overlays
```
cp -R PATH_TO_LINUX/arch/arm64/boot/dts/broadcom/*.dtb /boot/firmware/ #destination is in rpi
cp -R PATH_TO_LINUX/arch/arm64/boot/dts/overlays/*.dtb* /boot/firmware/overlays/ #destination is in rpi
```
All done. Reboot
```
sudo reboot
```
