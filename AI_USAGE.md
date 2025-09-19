# AI Usage Log

I used AI to draft Terraform module skeletons, CI YAML, and helper scripts. Manual fixes:
- Reviewed and tightened IAM policies (never accept auto-generated policy blobs without review).
- Added tags, KMS usage, and encryption settings for buckets and RDS.
- Ensured private subnets do not auto-assign public IPs.

Prompts used included: create vpc module, ecs fargate module, github actions terraform workflow, and python inventory script.
