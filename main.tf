locals {
    project_name = "aws_ec2"
    environment = "development"
    region = "us-east-1a"
    owner = "aws"

    application = "${local.project_name}-${local.evironment}-${local.region}-${local.owner}"
}

