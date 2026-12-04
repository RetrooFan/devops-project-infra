variable "region" {
  type = string
}

variable "compartment_ocid" {
  type = string
}

variable "nixos_image_26_05_aarch64_ocid" {
  default = "ocid1.image.oc1.eu-frankfurt-1.aaaaaaaasihgph5qg6nugmsnsiwzfpsikcok33l23p6u5ztrlfnxp5emps5a"
}

variable "main_vcn_prefix" {
  type = string
}

variable "github_env" {
  type = string
}
