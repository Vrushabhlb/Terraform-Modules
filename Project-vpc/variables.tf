variable "region" {}
variable "project" {}
variable "vpc_cidr" {}
variable "public_subnets" {type = list(string)}   
variable "private_subnets" {type = list(string)}
variable "availability_zones" {type    = list(string)}
variable "bucket_name" {}
variable "dynamodb_table" {}