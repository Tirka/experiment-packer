source "qemu" "ubuntu_arm64" {
  iso_url      = var.source_image_url
  iso_checksum = var.source_image_checksum
  disk_image   = true

  qemu_binary  = var.qemu_binary
  machine_type = "virt"
  accelerator  = var.accelerator
  cpu_model    = var.cpu_model

  efi_boot          = true
  efi_firmware_code = var.efi_firmware_code
  efi_firmware_vars = var.efi_firmware_vars

  cpus            = var.cpus
  memory          = var.memory
  headless        = var.headless
  disk_size       = var.disk_size
  disk_interface  = "virtio"
  net_device      = "virtio-net"
  cdrom_interface = "virtio-scsi"

  format           = "qcow2"
  use_backing_file = false
  skip_compaction  = true
  disk_compression = false
  output_directory = var.output_directory
  vm_name          = var.vm_name

  cd_label = "cidata"
  cd_content = {
    "meta-data" = file("${path.root}/cloud-init/meta-data")
    "user-data" = templatefile("${path.root}/cloud-init/user-data.pkrtpl", {
      ssh_username = var.ssh_username
      ssh_password = var.ssh_password
    })
  }

  boot_wait                 = "30s"
  ssh_username              = var.ssh_username
  ssh_password              = var.ssh_password
  ssh_timeout               = var.ssh_timeout
  ssh_clear_authorized_keys = true

  shutdown_command = "sudo shutdown -P now"
  shutdown_timeout = "10m"
}

build {
  name    = "ubuntu-arm64-golden"
  sources = ["source.qemu.ubuntu_arm64"]

  provisioner "shell" {
    inline = [
      "cloud-init status --wait",
      "test -x /usr/bin/cloud-init",
      "test ! -e /etc/cloud/cloud-init.disabled",
    ]
  }

  provisioner "ansible" {
    playbook_file = "${path.root}/ansible/playbook.yml"
    user          = var.ssh_username
    extra_arguments = [
      "--extra-vars",
      "ansible_python_interpreter=/usr/bin/python3",
    ]
    ansible_env_vars = [
      "ANSIBLE_HOST_KEY_CHECKING=False",
      "ANSIBLE_PIPELINING=False",
    ]
    sftp_command = "/usr/lib/openssh/sftp-server -e"
  }

  provisioner "shell" {
    inline = [
      "sudo passwd -l ${var.ssh_username}",
      "sudo rm -f /etc/ssh/sshd_config.d/50-cloud-init.conf",
      "sudo cloud-init clean --logs --seed --machine-id",
    ]
  }
}
