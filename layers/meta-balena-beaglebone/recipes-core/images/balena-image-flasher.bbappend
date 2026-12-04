include balena-image.inc

IMAGE_INSTALL:append:beaglebone = " beagleboard-devicetrees"
IMAGE_INSTALL:append:beaglebone = " u-boot-bb.org-extlinux"
IMAGE_INSTALL:append:beaglebone-ai64 = " mmc-utils vxd-dec-fw"
