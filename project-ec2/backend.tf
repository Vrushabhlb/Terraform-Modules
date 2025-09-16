terraform {
  backend "s3" {
    bucket = "savrush-terraform-state-bucket-12345"
    key    = "project-ec2/terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "my-terraform-locks"
    encrypt = true
  }
}