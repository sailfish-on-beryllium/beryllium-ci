#!/bin/sh
# Build the image from the kickstart; the adaptation packages come from the
# package repository named in it. Same call as the sailfishos-porters-ci
# projects.
set -e
sudo zypper -n in kmod
sudo mic create fs --arch=$PORT_ARCH \
--tokenmap=ARCH:$PORT_ARCH,RELEASE:$RELEASE,EXTRA_NAME:$EXTRA_NAME \
--record-pkgs=name,url \
--outdir=sfe-$DEVICE-$RELEASE$EXTRA_NAME \
--pack-to=sfe-$DEVICE-$RELEASE$EXTRA_NAME.tar.bz2 \
Jolla-@RELEASE@-$DEVICE-@ARCH@.ks
ls -l sfe-$DEVICE-$RELEASE$EXTRA_NAME
