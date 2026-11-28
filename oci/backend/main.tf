module "buckets" {
  source           = "./buckets"
  compartment_ocid = var.compartment_ocid
  bucket_name      = var.bucket_name
}

module "policies" {
  source           = "./policies"
  compartment_ocid = var.compartment_ocid
  bucket_name      = var.bucket_name
}
