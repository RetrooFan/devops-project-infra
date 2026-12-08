module "core" {
  source           = "./core"
  compartment_ocid = var.compartment_ocid
  env_name         = var.env_name
}

data "oci_core_boot_volumes" "nixos_boot_volume_delete_after_import" {
  compartment_id      = var.compartment_ocid
  availability_domain = module.core.availability_domain_delete_after_import

  filter {
    name   = "display_name"
    values = ["nixos-vps-${var.env_name} (Boot Volume)"]
  }

  filter {
    name   = "state"
    values = ["AVAILABLE"]
  }
}

import {
  to = module.core.oci_core_boot_volume.nixos_boot_volume
  id = data.oci_core_boot_volumes.nixos_boot_volume_delete_after_import.boot_volumes[0].id
}
