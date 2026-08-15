# ARM64 golden qcow2 image

This project uses Packer and QEMU to clone a vanilla Ubuntu ARM64 cloud
image, boot it with temporary NoCloud metadata, and emit a standalone qcow2
image. It is intentionally free of application-specific provisioning.

The baked image retains cloud-init. Before shutdown, the build removes the
temporary SSH authorization and cleans cloud-init's logs, seed data, and
machine identity so the next boot processes fresh datasource metadata.

## Requirements

- Packer 1.14 or newer
- QEMU with `qemu-system-aarch64`
- An Ubuntu ARM64 cloud image in qcow2 format with cloud-init installed
- ARM64 UEFI code and variable-store firmware files

The defaults target Homebrew QEMU on Apple Silicon and use the HVF
accelerator.

## Configure

Copy the example variables file:

```sh
cp image.auto.pkrvars.hcl.example image.auto.pkrvars.hcl
```

Set `source_image_url` to your vanilla image. A local image should use an
absolute `file://` URL. Set `source_image_checksum` to a Packer checksum such
as `sha256:<digest>`:

```sh
shasum -a 256 /absolute/path/to/ubuntu-arm64.img
```

The configured `disk_size` must not be smaller than the source image's virtual
disk size.

## Build

```sh
packer init .
packer fmt -check .
packer validate .
packer build .
```

The default artifact is `output/ubuntu-arm64-golden.qcow2`.

## Other ARM64 build hosts

On ARM64 Linux, override `accelerator` with `kvm` and point the EFI variables
at the host's AAVMF/EDK2 files. If hardware acceleration is unavailable, use
`tcg` and select a compatible emulated `cpu_model` instead of `host`.

The accelerator affects only the bake process; the resulting standalone
qcow2 image is not tied to HVF.
