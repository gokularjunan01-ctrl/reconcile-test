terraform {
  backend "s3" {
    bucket = "tfstate-company-dev"
    key    = "txn-reconcile/dev/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "tf-locks-dev"
  }
}
