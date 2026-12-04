# Customize balenaos-img
BALENA_BOOT_PARTITION_FILES:beaglebone = " \
    MLO: \
    u-boot.img: \
    "

BALENA_BOOT_PARTITION_FILES:beaglebone-ai64 = " \
    ${TOPDIR}/tmp-k3r5/deploy/images/${MACHINE}/sysfw.itb:/sysfw.itb \
    ${TOPDIR}/tmp-k3r5/deploy/images/${MACHINE}/tiboot3.bin:/tiboot3.bin \
    tispl.bin: \
    u-boot.img: \
    "
# Beaglebone expects the kernel and dtbs on rootfs
IMAGE_INSTALL:append = " kernel-image-initramfs kernel-devicetree wlconf"

IMAGE_INSTALL:append = " beagle-serial"

# Fixes error: packages already installed
# by kernel-image-initramfs
IMAGE_INSTALL:remove = " kernel-image-zimage"

IMAGE_INSTALL:remove = " bb-wl18xx-bluetooth bb-wl18xx-wlan0"
IMAGE_INSTALL:append = " bb-wl18xx-btwl"
