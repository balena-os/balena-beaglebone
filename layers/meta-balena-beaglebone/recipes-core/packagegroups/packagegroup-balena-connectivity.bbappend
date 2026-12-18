CONNECTIVITY_FIRMWARES:remove = "linux-firmware-ath10k"

# /usr/lib/firmware/ti-connectivity is deleted by meta-ti in favor of other packages
# (wl18xx-fw for example replaces linux-firmware-wl18xx, and the former is actually needed for hw in this repo)
# linux-firmware-wl12xx we don't even need for the hw in this repo and we have to remove it to avoid packaging errors since ti-connectivity is gone

CONNECTIVITY_FIRMWARES:remove = "linux-firmware-wl12xx"
CONNECTIVITY_FIRMWARES:remove = "linux-firmware-wl18xx"
CONNECTIVITY_FIRMWARES:append:beaglebone = " wl18xx-fw"
