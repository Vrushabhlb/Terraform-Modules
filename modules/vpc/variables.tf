variable "vpc_cidr" {}
variable "project" {}
variable "public_subnets" {
  type = list(string)
}
variable "availability_zones" {
  type = list(string)
}
variable "private_subnets" {
  type = list(string)
}
