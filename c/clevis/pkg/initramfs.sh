# The script is to be sourced by install section
# It contains only variables and functions, to be called by install section
# No surprize execution
# I've intended it be verbose and thorough in documenting
# each step and component in order to avoid surprizes

filelist=()
# List of files to be included. (Here array is initialized)
# lest there is confusion.
# This initrd fragment is to be layered on top of main initrd

dracutmoddir="$installroot/usr/lib/dracut/modules.d"
# Where a lot of hooks and helper scripts are present

filelist+=("$pkgdir/usr/bin/clevis")
# The main clevis command

filelist+=("$pkgdir/usr/bin/clevis-pin-tpm2")
# TPM 2 module for clevis
# (Using the separately packaged rewritten version)

filelist+=($pkgdir/usr/bin/clevis-{encrypt,decrypt}-tang)
# Tang module for clevis -- network-based authentication
# NOTE: Tang is not packaged yet, this is vestigal

filelist+=(
 $pkgdir/usr/bin/clevis-luks-*
 $pkgdir/usr/lib/clevis/
 $pkgdir/usr/lib/systemd/system/clevis-luks-*
)
# Helpers for LUKS

# List dracut helpers and with separate variables
# CAREFULLY place dracut hooks. They need to work with a pre-built initrd
# Ideally alternative mechanism

prepare_subdirs() {
 true
 # Make all directories and subdirectories beforehand
}

out_dir_prepare() { #out_dir component
 true
 # Copying the filelist as required.
}
