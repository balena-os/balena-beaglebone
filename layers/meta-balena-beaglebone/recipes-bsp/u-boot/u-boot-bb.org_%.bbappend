inherit resin-u-boot

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:beaglebone = " \
    file://balenaos_beaglebone.cfg \
"

SRC_URI:append:beaglebone-ai64 = " \
    file://balenaos_beaglebone-ai64.cfg \
"
