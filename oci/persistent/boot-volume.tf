data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}

resource "oci_core_boot_volume" "nixos_boot_volume" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = var.compartment_ocid

  source_details {
    type = "bootVolume"
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [source_details]
  }
}

data "oci_core_boot_volumes" "nixos_boot_volume_delete_after_import" {
  compartment_id      = var.compartment_ocid
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name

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
  to = oci_core_boot_volume.nixos_boot_volume
  id = data.oci_core_boot_volumes.nixos_boot_volume_delete_after_import.boot_volumes[0].id
}
