//Import vpc state from project-vpc
data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket = "savrush-terraform-state-bucket-12345"
    key    = "project-vpc/terraform.tfstate"
    region = "us-east-1"
  }
  
}

module "ec2" {
  source = "../modules/ec2"
  instance_type = var.instance_type
  project = var.project
  public_subnets_ids = data.terraform_remote_state.vpc.outputs.public_subnets_ids
  private_subnets_ids = data.terraform_remote_state.vpc.outputs.private_subnets_ids
  
}





