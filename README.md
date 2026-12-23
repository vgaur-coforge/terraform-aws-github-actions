# AWS VPC + EC2 with Terraform modules and GitHub Actions

Creates a VPC (10.0.0.0/16), public subnet (10.0.1.0/24), internet gateway, route table, EC2 instance, key pair, and outbound-only security group in ap-south-1.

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
