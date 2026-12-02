# data "oci_core_images" "ubuntu" {
#   compartment_id           = var.compartment_ocid
#   operating_system         = "Canonical Ubuntu"
#   operating_system_version = "22.04"
#   shape                    = "VM.Standard.A1.Flex"
#   sort_by                  = "TIMECREATED"
#   sort_order               = "DESC"
# }

# resource "oci_core_vcn" "vps_vcn" {
#   cidr_block     = "10.0.0.0/16"
#   compartment_id = var.compartment_ocid
#   display_name   = "vps-vcn"
#   dns_label      = "vpsvcn"
# }
