inherit resin-u-boot

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " \
	file://balenaos.cfg \
"

UBOOT_EXTLINUX_LABELS = "balenaOS"
UBOOT_EXTLINUX_ROOT = "root=LABEL=flash-rootA"
UBOOT_EXTLINUX_KERNEL_ARGS += "${os_cmdline}"
UBOOT_EXTLINUX_FDTDIR = "../dtb/ti/omap"
