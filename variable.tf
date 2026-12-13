variable "cidr_block" {
    type    = string
    cidr_block = "10.0.0.0/16"
    description "VPC CIDR block"
}

variable "subnet_cidr_block" {
    type    = string
    subnet_cidr_block = "10.0.1.0/16"
    description "VPC SUBNET CIDR block"
}

variable "subnet_cidr_block" {
    type    = string
    route_table_cidr_block = "10.0.1.0/16"
    description "VPC rt table CIDR block"
}