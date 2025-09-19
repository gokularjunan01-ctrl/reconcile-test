terraform {
  backend "s3" {
    bucket         = "txn-reconcile-prod-tfstate"
    key            = "terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "txn-reconcile-prod-locks"
    encrypt        = true
  }
}
