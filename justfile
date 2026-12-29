key := "9D34C49BD3AD4360094F5318729F6BE4A82641BC"
ppa := "ppa:p4p4j0hn/ppa"
export_dir := env("GBP_EXPORT_DIR", env("HOME") + "/build")

# Finalize changelog from git commits
release version="":
    gbp dch --release --distribution=stonking {{ if version != "" { "--new-version=" + version } else { "" } }}

# Build signed source package into the export dir
build:
    mkdir -p {{export_dir}}
    gbp buildpackage --git-export-dir={{export_dir}} -S -k{{key}}

# Test-build the binary in a clean chroot
test:
    sbuild -d stonking {{export_dir}}/*.dsc

# Upload to the PPA
upload:
    dput {{ppa}} {{export_dir}}/*_source.changes

clean:
    debclean --cleandebs
    rm -f {{export_dir}}/kernel-snap-ubuntu-modules_*
