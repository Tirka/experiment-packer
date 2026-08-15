variable "source_image_url" {
  type        = string
  description = "URL or absolute path to the vanilla Ubuntu ARM64 qcow2 image."
}

variable "source_image_checksum" {
  type        = string
  description = "Checksum in Packer format, for example sha256:<digest>."
}

variable "qemu_binary" {
  type        = string
  description = "ARM64 QEMU system binary."
  default     = "qemu-system-aarch64"
}

variable "accelerator" {
  type        = string
  description = "QEMU accelerator. Use hvf on Apple Silicon, kvm on ARM64 Linux, or tcg as a fallback."
  default     = "hvf"
}

variable "cpu_model" {
  type        = string
  description = "CPU model exposed to the guest."
  default     = "host"
}

variable "efi_firmware_code" {
  type        = string
  description = "Path to the read-only ARM64 UEFI firmware code image."
  default     = "/opt/homebrew/share/qemu/edk2-aarch64-code.fd"
}

variable "efi_firmware_vars" {
  type        = string
  description = "Path to the writable ARM64 UEFI variable store template."
  default     = "/opt/homebrew/share/qemu/edk2-arm-vars.fd"
}

variable "output_directory" {
  type        = string
  description = "Directory for the completed qcow2 image."
  default     = "output"
}

variable "vm_name" {
  type        = string
  description = "Filename of the completed qcow2 image."
  default     = "ubuntu-arm64-golden.qcow2"
}

variable "disk_size" {
  type        = string
  description = "Virtual size of the completed disk."
  default     = "20G"
}

variable "cpus" {
  type        = number
  description = "Number of virtual CPUs used while baking."
  default     = 4
}

variable "memory" {
  type        = number
  description = "Memory in MiB used while baking."
  default     = 4096
}

variable "ssh_username" {
  type        = string
  description = "Temporary cloud-init user used by Packer."
  default     = "packer"
}

variable "ssh_password" {
  type        = string
  sensitive   = true
  description = "Temporary password for the bake-time SSH user. Locked before the image is finalized."
  default     = "packer"
}

variable "ssh_timeout" {
  type        = string
  description = "Maximum time to wait for the temporary SSH user."
  default     = "20m"
}

variable "headless" {
  type        = bool
  description = "Run QEMU without opening a display window."
  default     = true
}
