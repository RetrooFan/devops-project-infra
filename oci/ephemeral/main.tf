module "core" {
  source                         = "./core"
  compartment_ocid               = var.compartment_ocid
  nixos_image_26_05_aarch64_ocid = var.nixos_image_26_05_aarch64_ocid
  main_vcn_prefix                = var.main_vcn_prefix
  github_env                     = var.github_env
}
