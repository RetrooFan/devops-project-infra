module "core" {
  source           = "./core"
  region           = var.region
  compartment_ocid = var.compartment_ocid
}
