data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}

# data "oci_core_images" "nixos_image" { # used in oci_core_instance.nixos_vps
#   compartment_id = var.compartment_ocid
#   state          = "AVAILABLE"

#   filter {
#     name   = "display_name"
#     values = ["nixos-image-26.05-aarch64-linux"]
#   }
# }

data "oci_core_boot_volumes" "nixos_boot_volume" {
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
