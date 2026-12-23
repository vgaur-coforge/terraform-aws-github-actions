# VPC-only Terraform GitHub Actions pipeline
Creates a VPC (10.0.0.0/16), public subnet (10.0.1.0/24), internet gateway, route table and association in ap-south-1. No EC2.

Prerequisites: create a private versioned S3 bucket and DynamoDB locking table with String partition key LockID in ap-south-1. Create a least-privilege IAM access key with VPC and state backend permissions. GitHub secrets: AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY. GitHub variables: TF_STATE_BUCKET, TF_LOCK_TABLE.

<<<<<<< HEAD
Pull requests plan; pushes to main apply. Review the plan before merging. Protect main and rotate AWS keys.
=======
## Prerequisites
1. Create an S3 bucket for Terraform state and a DynamoDB table with partition key `LockID` (String) in ap-south-1. Enable bucket versioning and block public access. These are bootstrap resources, not managed by this Terraform root module.
2. Create a dedicated IAM user with programmatic access and least-privilege permissions for the Terraform-managed resources and S3/DynamoDB backend. Generate an access key and store it only in GitHub Actions secrets.
3. Set GitHub Actions secrets `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, and `EC2_PUBLIC_KEY` (contents of an SSH **public** key, not private key).
4. Set GitHub Actions variables `TF_STATE_BUCKET` and `TF_LOCK_TABLE`.
5. Protect `main` with required reviews. Merging to main applies infrastructure; pull requests only plan. Workflow dispatch on main also applies.

## Usage
Commit to GitHub. A pull request runs fmt/validate/plan. Merge to main to apply. Review the plan before merge.

No inbound security group rules are enabled. Use AWS Systems Manager Session Manager (after adding an instance profile and required IAM permissions) or explicitly configure restricted SSH access if needed.

**Costs:** EC2, EBS, and public IPv4 may incur AWS charges. Destroy resources when no longer needed with `terraform destroy` using the same backend and credentials.

**Production improvements:** Pin action SHAs, restrict IAM permissions and rotate access keys, require GitHub environment approval for apply, and consider S3 native lockfile backend for newer Terraform versions.
test
>>>>>>> 974a1cbab93e6a10b6a7be5cf4b601766958dd54
