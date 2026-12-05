module "core" {
  source           = "./core"
  region           = var.region
  compartment_ocid = var.compartment_ocid
  env_name         = var.env_name
  bucket_name      = var.bucket_name
  namespace        = var.namespace
}
