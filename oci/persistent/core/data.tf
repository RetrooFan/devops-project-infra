data "oci_core_vcns" "main_vcn" {
  compartment_id = var.compartment_ocid
  display_name   = "main-vcn-${var.env_name}"
}

data "oci_core_subnets" "main_vcn_subnet" {
  compartment_id = var.compartment_ocid
  vcn_id         = data.oci_core_vcns.main_vcn.virtual_networks[0].id
  display_name   = "main-vcn-subnet-${var.env_name}"
}

data "oci_core_instances" "nixos_vps" {
  compartment_id = var.compartment_ocid
  display_name   = "nixos-vps-${var.env_name}"
  state          = "RUNNING"
}

data "oci_core_private_ips" "nixos_vps_private_ips" {
  subnet_id  = data.oci_core_subnets.main_vcn_subnet.subnets[0].id
  ip_address = data.oci_core_instances.nixos_vps.instances[0].private_ip
}

data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}
