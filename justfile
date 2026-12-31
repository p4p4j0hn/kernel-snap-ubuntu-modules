key := env("DEBSIGN_KEYID")
ppa := env("PPA")
export_dir := env("GBP_EXPORT_DIR", env("HOME") + "/build")

# Finalize changelog from git commits
release version="":
    gbp dch --release {{ if version != "" { "--new-version=" + version } else { "" } }}

# Build signed source package into the export dir
build:
    mkdir -p {{export_dir}}
    gbp buildpackage --git-export-dir={{export_dir}} -S -k{{key}}

# Test-build the binary in a clean chroot
test:
    sbuild -d stonking $(ls -t {{export_dir}}/*.dsc | head -1)

# Upload to the PPA
upload:
    dput {{ppa}} $(ls -t {{export_dir}}/*_source.changes | head -1)

clean:
    debclean --cleandebs
