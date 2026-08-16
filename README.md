# ARM64 golden qcow2 image

This project uses Packer and QEMU to clone a vanilla Ubuntu ARM64 cloud
image, boot it with temporary NoCloud metadata, and emit a standalone qcow2
image. Ansible configures the guest after cloud-init finishes; add packages
and tasks under `ansible/roles/image`.

The baked image retains cloud-init. Before shutdown, the build removes the
temporary SSH authorization and cleans cloud-init's logs, seed data, and
machine identity so the next boot processes fresh datasource metadata.

## Requirements

- mise (installs Packer and ansible-core)
- QEMU with `qemu-system-aarch64`
- An Ubuntu ARM64 cloud image in qcow2 format with cloud-init installed
- ARM64 UEFI code and variable-store firmware files

The defaults target Homebrew QEMU on Apple Silicon and use the HVF
accelerator.

The default artifact is `output/ubuntu-arm64-golden.qcow2`.

## Other ARM64 build hosts

On ARM64 Linux, override `accelerator` with `kvm` and point the EFI variables
at the host's AAVMF/EDK2 files. If hardware acceleration is unavailable, use
`tcg` and select a compatible emulated `cpu_model` instead of `host`.

The accelerator affects only the bake process; the resulting standalone
qcow2 image is not tied to HVF.
