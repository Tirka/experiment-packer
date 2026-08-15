# Copy this file to image.auto.pkrvars.hcl and update the source values.
source_image_url      = "vanilla/noble-server-cloudimg-arm64.img"
source_image_checksum = "sha256:4a281a921b8d7db952895ab619736f10efe9f63e111fa5b5779ed18f023818aa"

# Homebrew QEMU defaults on Apple Silicon. Override these when QEMU is
# installed elsewhere.
efi_firmware_code = "/opt/homebrew/share/qemu/edk2-aarch64-code.fd"
efi_firmware_vars = "/opt/homebrew/share/qemu/edk2-arm-vars.fd"

# Optional build sizing.
cpus      = 4
memory    = 4096
disk_size = "20G"
