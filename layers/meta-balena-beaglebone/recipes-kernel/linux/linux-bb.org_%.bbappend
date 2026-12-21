inherit kernel-balena

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
	file://0001-ipv4-free-inet_opt-and-ireq_opt-after-an-RCU-grace-.patch \
	file://tls-set-the-copy-cursor-before-cloning-plaintext.patch \
"

SRC_URI:append:beaglebone = " \
	file://rtc-omap-Prevent-kernel-panic-and-reboot-on-shutdown.patch \
	file://0001-Add-hm3301-driver-from-Seeed.patch \
"

KERNEL_DEVICETREE:append:beaglebone = " ti/omap/BB-I2C1-HM3301.dtbo"

BALENA_CONFIGS:append:beaglebone-ai64 = " bbai64_uart"
BALENA_CONFIGS[bbai64_uart] = " \
    CONFIG_SERIAL_8250=y \
    CONFIG_SERIAL_8250_CONSOLE=y \
    CONFIG_SERIAL_8250_OMAP=y \
    CONFIG_SERIAL_EARLYCON=y \
"

BALENA_CONFIGS:append = " bt_hciuart"
BALENA_CONFIGS[bt_hciuart] = " \
	CONFIG_BT_HCIUART=m \
	CONFIG_BT_HCIUART_SERDEV=y \
	CONFIG_BT_HCIUART_H4=y \
	CONFIG_BT_HCIUART_LL=y \
"

BALENA_CONFIGS:append = " hm3301"
BALENA_CONFIGS[hm3301] = " \
        CONFIG_HM3301=m \
"

# These device types have been using the aufs storage driver,
# and during a HUP the storage in the inactive sysroot will
# still be aufs, so we need to include the aufs driver further
# for them, as per the internal thread
# https://www.flowdock.com/app/rulemotion/resin-devices/threads/K2TQiSUfNDqBT5Ih6cciNI2d9QJ
BALENA_CONFIGS:append:beaglebone = " aufs"
BALENA_CONFIGS:append:beaglebone-green = " aufs"
BALENA_CONFIGS:append:beaglebone-green-wifi = " aufs"

BALENA_CONFIGS:append = " core-optimization"
BALENA_CONFIGS[core-optimization] = " \
    CONFIG_CC_OPTIMIZE_FOR_SIZE=y \
"

# beaglebone (AM335x) has no USB3/xHCI controller, no Vivante (etnaviv) GPU
# (display is via CONFIG_DRM_TILCDC), and no raw NAND/NOR flash chip
# (storage is eMMC/SD via the MMC controller, not MTD) -- these are dead
# code on this hardware, not feature removals.
BALENA_CONFIGS:append:beaglebone = " reduce-kernel-size"
BALENA_CONFIGS[reduce-kernel-size] = " \
    CONFIG_USB_XHCI_HCD=n \
    CONFIG_DRM_ETNAVIV=n \
    CONFIG_MTD_RAW_NAND=n \
    CONFIG_MTD_UBI=n \
    CONFIG_UBIFS_FS=n \
    CONFIG_JFFS2_FS=n \
"

# move deployed .dtbo files into ${DEPLOYDIR}/overlays/
do_deploy:append:beaglebone() {
    if ls ${DEPLOYDIR}/*.dtbo >/dev/null 2>&1; then
        install -d ${DEPLOYDIR}/overlays
        mv ${DEPLOYDIR}/*.dtbo ${DEPLOYDIR}/overlays/
    fi
}

# move packaged .dtbo files into /boot/overlays/ inside ${PKGD} so we have the correct kernel-devicetree package
PACKAGE_PREPROCESS_FUNCS:append:beaglebone = " move_dtbos_to_overlays"

move_dtbos_to_overlays() {
    if ls ${PKGD}/boot/*.dtbo >/dev/null 2>&1; then
        install -d ${PKGD}/boot/overlays
        cp ${PKGD}/boot/*.dtbo ${PKGD}/boot/overlays/
        rm -f ${PKGD}/boot/*.dtbo
    fi
}

FILES:${KERNEL_PACKAGE_NAME}-devicetree:append:beaglebone = " /boot/overlays/*.dtbo"
