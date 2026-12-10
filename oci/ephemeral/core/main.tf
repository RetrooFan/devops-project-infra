resource "oci_core_vcn" "main_vcn" {
  cidr_block     = "${var.main_vcn_prefix}.0.0/16"
  compartment_id = var.compartment_ocid
  display_name   = "main-vcn-${var.env_name}"
  dns_label      = "mainvcn"
}

resource "oci_core_internet_gateway" "main_igw" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "main-igw-${var.env_name}"
}

resource "oci_core_default_route_table" "main_vcn_rt" {
  manage_default_resource_id = oci_core_vcn.main_vcn.default_route_table_id
  display_name               = "main-vcn-rt-${var.env_name}"

  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.main_igw.id
  }
}

resource "oci_core_default_security_list" "main_vcn_sl" {
  manage_default_resource_id = oci_core_vcn.main_vcn.default_security_list_id
  display_name               = "main-vcn-sl-${var.env_name}"

  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
  }

  ingress_security_rules {
    protocol = "6" # 6 = TCP
    source   = "0.0.0.0/0"

    tcp_options {
      min = 80
      max = 80
    }
  }

  ingress_security_rules {
    protocol = "6" # 6 = TCP
    source   = "0.0.0.0/0"

    tcp_options {
      min = 443
      max = 443
    }
  }

  ingress_security_rules {
    protocol = "6" # 6 = TCP
    source   = "0.0.0.0/0"

    tcp_options {
      min = 55627
      max = 55627
    }
  }
}

resource "oci_core_subnet" "main_vcn_subnet" {
  cidr_block     = "${var.main_vcn_prefix}.0.0/24"
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "main-vcn-subnet-${var.env_name}"
  dns_label      = "mainvcnsubnet"
  route_table_id = oci_core_default_route_table.main_vcn_rt.id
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
