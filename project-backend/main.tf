module "backend" {
  source = "../modules/backend"
  bucket_name = var.bucket_name
  dynamodb_table = var.dynamodb_table
  
}