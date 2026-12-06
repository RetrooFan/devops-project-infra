resource "oci_core_public_ip" "reserved_ip_0" {
  compartment_id = var.compartment_ocid
  display_name   = "reserved-ip-0-${var.env_name}"
  lifetime       = "RESERVED"

  lifecycle {
    prevent_destroy = true
  }

  # # private_ip_id  = data.oci_core_private_ips.vps_private_ips.private_ips[0].id
  # private_ip_id  = data.terraform_remote_state.ephemeral.outputs.github_bot_id
}
