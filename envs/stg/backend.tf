terraform {
  backend "s3" {
    bucket         = "txn-reconcile-stg-tfstate"
    key            = "terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "txn-reconcile-stg-locks"
    encrypt        = true
  }
}
