module "core" {
  source                         = "./core"
  compartment_ocid               = var.compartment_ocid
  env_name                       = var.env_name
  nixos_image_26_05_aarch64_ocid = var.nixos_image_26_05_aarch64_ocid
  main_vcn_prefix                = var.main_vcn_prefix
}
