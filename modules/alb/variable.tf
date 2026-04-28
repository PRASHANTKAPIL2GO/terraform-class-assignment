variable "vpc_id" {
  default = "vpc-0358f1d42c8c9bb82"
}

variable "public_subnet_ids" {
  default = ["subnet-04e3396d031a985e6","subnet-037b4cbd238e6a2de"]
}

variable "log_bucket_id" {
  default = "project-tf-prashant"
}

variable "region" {
  default = "us-east-1"
}