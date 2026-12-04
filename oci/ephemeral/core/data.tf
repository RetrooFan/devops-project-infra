data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}

data "oci_core_private_ips" "nixos_vps_private_ips" {
  subnet_id  = oci_core_subnet.main_vcn_subnet.id
  ip_address = oci_core_instance.nixos_vps.private_ip
}
