data "terraform_remote_state" "ephemeral" {
  backend = "oci"

  config = {
    bucket              = var.bucket_name
    namespace           = var.namespace
    key                 = "terraform-states/ephemeral.tfstate"
    region              = var.region
    auth                = "SecurityToken"
    config_file_profile = "DEFAULT"
  }
}
