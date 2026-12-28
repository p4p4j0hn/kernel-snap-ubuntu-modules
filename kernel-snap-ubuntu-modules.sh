#!/bin/bash
# Workaround for LP #2166502: snapd does not symlink the ubuntu/ module
# subtree from the kernel snap into its writable drivers tree, so modules
# under ubuntu/dkms (zfs) cannot be found by modprobe.
set -euo pipefail
ver=$(uname -r)
tree=/var/lib/snapd/kernel
for rev in "$tree"/*/*/; do
  mods="$rev/lib/modules/$ver"
  [ -d "$mods" ] || continue
  [ -e "$mods/ubuntu" ] && continue
  [ -L "$mods/kernel" ] || continue
  target=$(readlink "$mods/kernel")
  ln -s "${target%/kernel}/ubuntu" "$mods/ubuntu"
done
depmod -a "$ver"
modprobe zfs
