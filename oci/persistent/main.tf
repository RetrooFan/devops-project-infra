module "core" {
  source           = "./core"
  compartment_ocid = var.compartment_ocid
  env_name         = var.env_name
}
