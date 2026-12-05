resource "oci_core_public_ip" "reserved_ip_0" {
  compartment_id = var.compartment_ocid
  display_name   = "reserved-ip-0-${var.env_name}"
  lifetime       = "RESERVED"
}
