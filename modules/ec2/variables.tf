variable "instance_type" {}
variable "project" {}
variable "public_subnets_ids" { type = list(string) }
variable "private_subnets_ids" { type = list(string) }
