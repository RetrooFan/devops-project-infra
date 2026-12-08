resource "oci_core_public_ip" "reserved_ip_0" {
  compartment_id = var.compartment_ocid
  display_name   = "reserved-ip-0-${var.env_name}"
  lifetime       = "RESERVED"

  lifecycle {
    prevent_destroy = true
  }

  private_ip_id = data.oci_core_private_ips.nixos_vps_private_ips.private_ips[0].id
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
