# bucket name

variable "bucket_name" {
    type = string 
    name = "my-tf-bucket"
    description = "bucket name"

}

# tags

variable "tags" {
    type = string
    name = "my-bucket"
    description = "bucket tags"
}