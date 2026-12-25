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
