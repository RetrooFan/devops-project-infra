resource "oci_core_vcn" "main_vcn" {
  cidr_block     = "${var.main_vcn_prefix}.0.0/16"
  compartment_id = var.compartment_ocid
  display_name   = "main-vcn"
  dns_label      = "mainvcn"
}

resource "oci_core_internet_gateway" "main_igw" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "main-igw"
}

resource "oci_core_default_route_table" "main_vcn_rt" {
  manage_default_resource_id = oci_core_vcn.main_vcn.default_route_table_id

  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.main_igw.id
  }
}

resource "oci_core_default_security_list" "main_vcn_sl" {
  manage_default_resource_id = oci_core_vcn.main_vcn.default_security_list_id

  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
  }

  ingress_security_rules {
    protocol = "6" # 6 = TCP
    source   = "0.0.0.0/0"

    tcp_options {
      min = 22
      max = 22
    }
  }

  ingress_security_rules {
    protocol = "6" # 6 = TCP
    source   = "0.0.0.0/0"

    tcp_options {
      min = 80
      max = 80
    }
  }
}

resource "oci_core_subnet" "main_vcn_subnet" {
  cidr_block     = "${var.main_vcn_prefix}.0.0/24"
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "main-vcn-subnet"
  dns_label      = "mainvcnsubnet"
  route_table_id = oci_core_default_route_table.main_vcn_rt.id
}

resource "oci_core_instance" "nixos_vps" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = var.compartment_ocid
  display_name        = "nixos-vps"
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
    source_type = "image"
    source_id   = var.nixos_image_26_05_aarch64_ocid
  }
}

resource "oci_core_public_ip" "vps_reserved_ip0" {
  compartment_id = var.compartment_ocid
  display_name   = "vps-reserved-ip0"
  lifetime       = "RESERVED"
  private_ip_id  = data.oci_core_private_ips.nixos_vps_private_ips.private_ips[0].id

  lifecycle {
    prevent_destroy = true
  }
}
