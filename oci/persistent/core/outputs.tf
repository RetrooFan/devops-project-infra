output "availability_domain_delete_after_import" {
  value     = data.oci_identity_availability_domains.ads.availability_domains[0].name
  sensitive = true
}
