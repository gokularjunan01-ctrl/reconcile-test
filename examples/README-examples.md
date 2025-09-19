Quick start:
1. Create S3 backend buckets and DynamoDB lock tables for dev/stg/prod.
2. Update envs/*/terraform.tfvars with real container_image and names.
3. Run: ./scripts/tf_validate_and_plan.sh dev
4. Generate inventory CSV: python3 scripts/inventory_per_region.py --regions ap-south-1 > inventory.csv
5. Run tag report (dry-run): python3 scripts/tag_untagged.py --dry-run --regions ap-south-1
