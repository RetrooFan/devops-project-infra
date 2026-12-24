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

resource "oci_core_instance" "nixos_vps" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = var.compartment_ocid
  display_name        = "nixos-vps-${var.env_name}"
  shape               = "VM.Standard.A1.Flex"

  shape_config {
    ocpus         = 1
    memory_in_gbs = 6
  }

  create_vnic_details {
    subnet_id        = oci_core_subnet.main_vcn_subnet.id
    assign_public_ip = false
    private_ip       = "${var.main_vcn_prefix}.0.2"
  }

  source_details {
    # source_type             = "image"
    # source_id               = data.oci_core_images.nixos_image.images[0].id
    source_type             = "bootVolume"
    source_id               = data.oci_core_boot_volumes.nixos_boot_volume.boot_volumes[0].id
    boot_volume_size_in_gbs = 50
  }

  preserve_boot_volume = true
}
