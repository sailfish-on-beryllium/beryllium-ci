#!/bin/sh
# Build the image from the kickstart; the adaptation packages come from the
# package repository named in it. The sailfishos-porters-ci call, but as a
# loop image: the adaptation pattern has no kernel-modules package, so this
# is what droid-hal-device's build_packages.sh --mic runs for this device,
# and the kickstart's pack script expects its root.img and home.img.
set -e
RELEASEMAJORMINOR=$(echo "$RELEASE" | cut -d . -f 1,2)
RELEASEMAJOR=$(echo "$RELEASE" | cut -d . -f 1)
sudo zypper -n in kmod
sudo mic create loop --arch=$PORT_ARCH \
--tokenmap=ARCH:$PORT_ARCH,RELEASE:$RELEASE,RELEASEMAJORMINOR:$RELEASEMAJORMINOR,RELEASEMAJOR:$RELEASEMAJOR,EXTRA_NAME:$EXTRA_NAME \
--record-pkgs=name,url \
--outdir=sfe-$DEVICE-$RELEASE$EXTRA_NAME \
--copy-kernel \
Jolla-@RELEASE@-$DEVICE-@ARCH@.ks
ls -l sfe-$DEVICE-$RELEASE$EXTRA_NAME
