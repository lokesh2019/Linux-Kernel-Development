#ch4/helloworld_lkm/Makefile
#Simplest kernel module

# We are building for the raspberry-pi. Define the compiler prefix and tool names.
CROSS_COMPILE ?= aarch64-linux-gnu-
PWD    := $(shell pwd)
# Note that the KDIR path is within the build container that was used to cross compile raspberry-pi kernel.
# Book builds modules for local host, we build for raspberry-pi.
KDIR   := /work/Linux-Kernel-Development/rpi_work/kernel_rpi/linux
obj-m  += helloworld_lkm.o

all:
	make ARCH=arm64 CROSS_COMPILE=$(CROSS_COMPILE) -C $(KDIR) M=$(PWD) modules
install:
	make ARCH=arm64 CROSS_COMPILE=$(CROSS_COMPILE) -C $(KDIR) M=$(PWD) modules_install
clean:
	make ARCH=arm64 CROSS_COMPILE=$(CROSS_COMPILE) -C $(KDIR) M=$(PWD) clean
