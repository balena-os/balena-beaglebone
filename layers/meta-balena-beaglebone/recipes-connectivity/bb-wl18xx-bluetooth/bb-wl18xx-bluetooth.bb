DESCRIPTION = "BB WL18xx Bluetooth"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${BALENA_COREBASE}/COPYING.Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"

SRC_URI = " \
	file://bb-wl18xx-bluetooth \
	file://bb-wl18xx-bluetooth.service \
	file://TIInit_11.8.32.bts \
"

inherit allarch systemd

RDEPENDS:${PN} = "bash"

FILES:${PN} += "/lib/firmware/ti-connectivity/TIInit_11.8.32.bts"

do_install() {
	install -d ${D}/usr/bin
	install -m 0755 ${UNPACKDIR}/bb-wl18xx-bluetooth ${D}/usr/bin/bb-wl18xx-bluetooth
	install -d ${D}${systemd_unitdir}/system
	install -m 0644 ${UNPACKDIR}/bb-wl18xx-bluetooth.service ${D}${systemd_unitdir}/system/bb-wl18xx-bluetooth.service
	install -d ${D}/lib/firmware/ti-connectivity
	install -m 0644 ${UNPACKDIR}/TIInit_11.8.32.bts ${D}/lib/firmware/ti-connectivity/TIInit_11.8.32.bts
}

SYSTEMD_SERVICE:${PN} = "bb-wl18xx-bluetooth.service"
