provider "aws" { region = var.region }

module "vpc" { source = "../../modules/vpc" name = "txn" cidr_block = "10.10.0.0/16" azs = ["ap-south-1a","ap-south-1b"] tags = var.tags }
module "monitoring" { source = "../../modules/monitoring" audit_bucket_name = "company-audit-dev-logs" service_name = "txn-reconcileapi" log_retention_days = 90 tags = var.tags }
module "ecs_service" { source = "../../modules/ecs_service" service_name = "txn-reconcileapi" container_image = var.container_image region = var.region public_subnets = module.vpc.public_subnets alb_sg = "" cpu = "256" memory = "512" }
