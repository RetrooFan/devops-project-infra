module "core" {
  source                         = "./core"
  compartment_ocid               = var.compartment_ocid
  env_name                       = var.env_name
  main_vcn_prefix                = var.main_vcn_prefix
}
