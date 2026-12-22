module "ecr" {
  source          = "./ecr"
  env_name        = var.env_name
  repository_name = var.repository_name
}
