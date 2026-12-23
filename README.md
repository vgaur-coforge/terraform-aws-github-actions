# VPC-only Terraform GitHub Actions pipeline
Creates a VPC (10.0.0.0/16), public subnet (10.0.1.0/24), internet gateway, route table and association in ap-south-1. No EC2.

Prerequisites: create a private versioned S3 bucket and DynamoDB locking table with String partition key LockID in ap-south-1. Create a least-privilege IAM access key with VPC and state backend permissions. GitHub secrets: AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY. GitHub variables: TF_STATE_BUCKET, TF_LOCK_TABLE.

Pull requests plan; pushes to main apply. Review the plan before merging. Protect main and rotate AWS keys.
