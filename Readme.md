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
