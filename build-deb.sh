#!/bin/sh
set -eu
cd "$(dirname "$0")"
rm -rf debroot
mkdir -p debroot/DEBIAN debroot/usr/local/sbin debroot/etc/systemd/system \
  debroot/usr/share/doc/kernel-snap-ubuntu-modules
install -m 755 kernel-snap-ubuntu-modules.sh debroot/usr/local/sbin/
install -m 644 kernel-snap-ubuntu-modules.service debroot/etc/systemd/system/
install -m 644 README.md debroot/usr/share/doc/kernel-snap-ubuntu-modules/
cp debian/control debroot/DEBIAN/control
cp debian/postinst debian/prerm debian/postrm debroot/DEBIAN/
chmod 755 debroot/DEBIAN/postinst debroot/DEBIAN/prerm debroot/DEBIAN/postrm
find debroot -type d -exec chmod g-s {} + -exec chmod 755 {} +
dpkg-deb --build --root-owner-group debroot kernel-snap-ubuntu-modules_1.0_all.deb
