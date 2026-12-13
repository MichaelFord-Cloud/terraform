locals {
  project_name = "ecommerce"
  environment = "dev"
  region = "ukshotters"
  name = "michael"

  deployment_name = "server ${local.project_name}-${local.environment}-${local.name}-${local.region}"
}