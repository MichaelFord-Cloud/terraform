locals {
    project_name = "my-tf-project"   
}

output "project_name" {
    local.project_name 
}

locals {
    environment = "dev"
}

output "project_name" {
    local.environment
    local.region
    local.instance_type
}

#reuse defined values. 
#you can reuse values that are defining. 
#you can reuse values that are defined. you can reuse defined values.