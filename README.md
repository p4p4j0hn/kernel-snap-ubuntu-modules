# kernel-snap-ubuntu-modules

Workaround for [LP #2166502](https://bugs.launchpad.net/canonical-kernel-snaps/+bug/2166502):
snapd does not symlink the `ubuntu/` module subtree from the kernel snap
into its writable drivers tree (`/var/lib/snapd/kernel/<snap>/<rev>`),
so modules under `ubuntu/dkms` (zfs) cannot be found by modprobe on
kernel-snap systems. This breaks anything that loads ZFS by name,
including Canonical Workshop, which requires ZFS storage on Linux.

This package installs a oneshot systemd service that, at boot:

1. Finds snapd's drivers tree for the running kernel.
2. Creates the missing `ubuntu` symlink pointing into the same kernel
   snap revision the existing `kernel` symlink targets.
3. Runs `depmod` and loads the `zfs` module.

No kernel version or snap revision is hardcoded. The script is
idempotent and becomes a no-op once snapd creates the symlink itself.

## Install

    sudo apt install ./kernel-snap-ubuntu-modules_1.0_all.deb

## Uninstall

Once snapd fixes LP #2166502:

    sudo apt remove kernel-snap-ubuntu-modules

## Build the .deb

    dpkg-buildpackage -us -uc -b

or without debhelper:

    ./build-deb.sh
