# ARCHITECTURE

See the delivered terraform skeleton for a deployable baseline. Key points:
- Environments: dev / stg / prod (separate state backends)
- Runtime: ECS Fargate behind an Internet-facing ALB (HTTPS via ACM)
- Storage: RDS (Postgres) in private subnets, encrypted with KMS
- Logs: CloudWatch + CloudTrail + VPC Flow Logs -> encrypted S3 audit bucket
- Security: KMS, IAM least-privilege roles, private subnets, optional WAF & GuardDuty

Open questions:
- Do you require CloudHSM/HSM-backed keys?
- Route53 ownership & DNS delegation for ACM DNS validation?
- Exact RTO/RPO values to size DR (cross-region replicas configured as needed).

Risks / Next steps:
- Implement WAF rules, ECR image + runtime scanning, pentest evidence, and IAM reviews.
- Ensure Terraform state S3 buckets use SSE-KMS and strict bucket policies.
- Replace placeholder names and pin provider/module versions before prod.
