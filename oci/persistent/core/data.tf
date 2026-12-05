data "terraform_remote_state" "ephemeral" {
  backend = "oci"

  config = {
    bucket              = var.bucket_name
    namespace           = var.namespace
    key                 = "terraform-states/ephemeral.tfstate"
    region              = var.region
    auth                = "SecurityToken"
    config_file_profile = "DEFAULT"
  }
}

# data "oci_core_vcns" "main_vcn" {
#   compartment_id = var.compartment_ocid
#   display_name   = "main-vcn-${var.env_name}"
# }

# data "oci_core_subnets" "main_vcn_subnet" {
#   compartment_id = var.compartment_ocid
#   vcn_id         = data.oci_core_vcns.main_vcn.virtual_networks[0].id
#   display_name   = "main-vcn-subnet-${var.env_name}"
# }

# data "oci_core_instances" "nixos_vps" {
#   compartment_id = var.compartment_ocid
#   display_name   = "nixos-vps-${var.env_name}"
#   state          = "RUNNING"
# }

# data "oci_core_private_ips" "nixos_vps_private_ips" {
#   subnet_id  = data.oci_core_subnet.main_vcn_subnet.id
#   ip_address = data.oci_core_instance.nixos_vps.private_ip
# }
