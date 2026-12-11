SUMMARY = "BeagleBoard.org Device Trees and Overlays (v6.12.x-Beagle)"
HOMEPAGE = "https://github.com/beagleboard/BeagleBoard-DeviceTrees"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"

DEPENDS = "dtc-native"

SRC_URI = "git://github.com/beagleboard/BeagleBoard-DeviceTrees.git;protocol=https;branch=v6.12.x-Beagle"
SRCREV = "c8071cbd875c72a93dea2283c96782a30dc87ad4"

S = "${UNPACKDIR}/${BP}"

do_compile() {
    oe_runmake
}

do_install[depends] += "virtual/kernel:do_deploy"

do_install() {
    install -d ${D}/boot/dtb/ti/omap
    for dtbo in ${S}/src/arm/overlays/*.dtbo; do
        fname=$(basename "$dtbo")
        # Only install if linux-bb.org did not already deploy this .dtbo
        if [ ! -e "${DEPLOY_DIR_IMAGE}/ti/omap/${fname}" ] && [ ! -e "${DEPLOY_DIR_IMAGE}/${fname}" ]; then
            install -m 0644 "$dtbo" ${D}/boot/dtb/ti/omap/
        fi
    done
}

FILES:${PN} = "/boot/dtb/ti/omap/*.dtbo"

PACKAGE_ARCH = "${MACHINE_ARCH}"
