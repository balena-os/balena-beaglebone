# Flash to internal eMMC - kernel enumerates this, when SD card is in, as mmcblk1
INTERNAL_DEVICE_KERNEL:beaglebone = "mmcblk1"
# Except on the beaglebone-ai64
INTERNAL_DEVICE_KERNEL:beaglebone-ai64 = "mmcblk0"
