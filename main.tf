locals {
  environments = ["staging", "dev", "prod", "test"]


  environment_count = length(local.environments)
  
}


output "environment_count" {
  value = local.environment_count
}



# length returns the number of elements in a string