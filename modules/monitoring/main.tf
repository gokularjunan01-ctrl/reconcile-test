variable "audit_bucket_name" { type = string }
variable "service_name" { type = string }
variable "log_retention_days" { type = number }
variable "tags" { type = map(string) }

resource "aws_s3_bucket" "audit_bucket" {
  bucket = var.audit_bucket_name
  versioning { enabled = true }
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default { sse_algorithm = "aws:kms" }
    }
  }
  tags = var.tags
}

resource "aws_cloudwatch_log_group" "ecs" {
  name = "/ecs/${var.service_name}"
  retention_in_days = var.log_retention_days
}
