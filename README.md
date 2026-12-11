# Terraform AWS Enterprise Lab

## Objective

Hands-on Terraform learning focused on enterprise cloud infrastructure, reusable modules, networking, remote state management, automated testing and CI/CD.

## Environment

- AWS Region: us-east-2
- Authentication: AWS IAM Identity Center / SSO
- Terraform: 1.10 or newer
- AWS Provider: 6.x

## Completed Exercises

- AWS provider configuration and authentication
- VPC and subnet provisioning
- Internet Gateway and route tables
- Terraform state and dependency graphs
- Variables, locals and outputs
- Maps, objects and for_each
- Resource refactoring using moved blocks
- Reusable child modules
- Dynamic CIDR allocation using cidrsubnet()
- Public and private subnet filtering
- Input validation
- Multi-AZ networking architecture
- S3 backend bootstrapping with encryption, versioning and public access protection

## Resume Checkpoint

Step 11B: S3 remote state configuration and migration.

Verify whether remote state migration was previously completed, then continue with the state-locking experiment.

## Remaining Exercises

- S3 remote state migration
- Concurrent state locking using two terminals
- State versioning and recovery
- Terraform Test and mock providers
- GitHub Actions integration
- AWS OIDC authentication
- Terraform Enterprise architecture

## Rebuild Instructions

1. Authenticate to AWS using SSO.
2. Restore terraform.tfvars from terraform.tfvars.example.
3. Initialize and apply the bootstrap project.
4. Initialize and apply the aws-network project using local state.
5. Configure the S3 backend using backend.tf.example.
6. Migrate local state to S3.
7. Verify that terraform plan reports no changes.

## Cost Management

No NAT Gateways, EC2 instances or customer-managed KMS keys are required for this lab.

Destroy networking infrastructure before destroying the backend bucket.

Never commit Terraform state files, credentials or sensitive variable files.