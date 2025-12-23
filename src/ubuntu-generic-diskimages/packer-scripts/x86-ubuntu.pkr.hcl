packer {
  required_plugins {
    qemu = {
      source  = "github.com/hashicorp/qemu"
      version = "~> 1"
    }
  }
}

variable "image_name" {
  type    = string
  default = "x86-ubuntu"
}

variable "ssh_password" {
  type    = string
  default = "12345"
}

variable "ssh_username" {
  type    = string
  default = "gem5"
}

variable "ubuntu_version" {
  type    = string
  default = "24.04"
  validation {
    condition     = contains(["22.04", "24.04"], var.ubuntu_version)
    error_message = "Ubuntu version must be either 22.04 or 24.04."
  }
}

locals {
  iso_data = {
    "22.04" = {
      iso_url       = "https://old-releases.ubuntu.com/releases/jammy/ubuntu-22.04.2-live-server-amd64.iso"
      iso_checksum  = "sha256:5e38b55d57d94ff029719342357325ed3bda38fa80054f9330dc789cd2d43931"
      output_dir    = "x86-disk-image-22-04"
    }
    "24.04" = {
      iso_url       = "<https://old-releases.ubuntu.com/releases/noble/ubuntu-24.04-live-server-amd64.iso>"
      iso_checksum  = "sha256:8762f7e74e4d64d72fceb5f70682e6b069932deedb4949c6975d0f0fe0a91be3"
      output_dir    = "x86-disk-image-24-04"
    }
  }
}

source "qemu" "initialize" {
  accelerator      = "kvm"
  boot_command     = ["<wait180>",
                      "gem5<enter><wait>",
                      "12345<enter><wait>",
                      "sudo mv /etc/netplan/50-cloud-init.yaml.bak /etc/netplan/50-cloud-init.yaml<enter><wait>",
                      "12345<enter><wait>",
                      "sudo netplan apply<enter><wait>",
                      "<wait>"
                    ]
  cpus             = "4"
  disk_image       = true
  disk_size        = "5000"
  format           = "raw"
  headless         = "true"
  iso_checksum     = "sha256:58dfdabfd2510657776ad946c8c4e9cceacbd0806414690598a4f4808c2349b6"
  iso_urls         = ["/home/maria/Documentos/FAMAF/Tesis/gem5-res-tesis/src/ubuntu-generic-diskimages/x86-ubuntu-24.04-20250515/x86-ubuntu-20250515"]
  memory           = "8192"
  output_directory = local.iso_data[var.ubuntu_version].output_dir
  qemu_binary      = "/usr/bin/qemu-system-x86_64"
  qemuargs         = [["-cpu", "host"], ["-display", "none"]]
  shutdown_command = "echo '${var.ssh_password}'|sudo -S shutdown -P now"
  ssh_password     = "${var.ssh_password}"
  ssh_username     = "${var.ssh_username}"
  ssh_wait_timeout = "2m"
  vm_name          = "${var.image_name}"
  ssh_handshake_attempts = "10"
}

build {
  sources = ["source.qemu.initialize"]

  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/llvm-tesis/spectrev1"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_lfence"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_lfence_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_dfence"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_dfence_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_lfence"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_lfence_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_dfence"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_dfence_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_wp"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_wp_ext"
    destination = "/home/gem5/"
  }

  
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_lfence_wp"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_lfence_wp_ext"
    destination = "/home/gem5/"
  }



  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_dfence_wp"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev1_dfence_wp_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_wp"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_wp_ext"
    destination = "/home/gem5/"
  }

  
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_lfence_wp"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_lfence_wp_ext"
    destination = "/home/gem5/"
  }


  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_dfence_wp"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/security/bin/spectrev4_dfence_wp_ext"
    destination = "/home/gem5/"
  }

  
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/df_tests"
    destination = "/home/gem5/"
  }

  provisioner "file" {  
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_add"
    destination = "/home/gem5/"
  }
    provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_st"
    destination = "/home/gem5/"
  }
    provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_st2"
    destination = "/home/gem5/"
  }
    provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_st3"
    destination = "/home/gem5/"
  }
    provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_ld"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_ld2"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_test"
    destination = "/home/gem5/"
  }
  provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_test2"
    destination = "/home/gem5/"
  }
    provisioner "file" {
    source      = "/home/maria/Documentos/FAMAF/Tesis/tesis/dfence_resources/tests/bin/df_ssb"
    destination = "/home/gem5/"
  }

  provisioner "shell" {
    execute_command = "echo '${var.ssh_password}' | {{ .Vars }} sudo -E -S bash '{{ .Path }}'"
    scripts         = ["scripts/install-common-packages.sh",
                       "scripts/extract-x86-kernel.sh",
                       "scripts/update-gem5-init.sh",
                       "scripts/install-gem5-bridge.sh",
                       "scripts/install-user-packages.sh",
                      ]
    environment_vars = ["ISA=x86"]
    expect_disconnect = true
  }

  provisioner "shell" {
    execute_command = "echo '${var.ssh_password}' | {{ .Vars }} sudo -E -S bash '{{ .Path }}'"
    scripts = ["scripts/disable-systemd-services-x86.sh",
               "scripts/disable-network.sh"
              ]
    expect_disconnect = true
  }

}
