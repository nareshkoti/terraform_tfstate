# AWS Infrastructure with Terraform (S3 Remote Backend)

This project provisions AWS infrastructure—VPC, VPC endpoints, security groups, EC2 instances, and an Amazon RDS database—using Terraform with remote state stored in **Amazon S3**.

## Project Files

| File | Description |
| :--- | :--- |
| `versions.tf` | Terraform version, AWS provider configuration, and S3 remote backend block |
| `variables.tf` | Input variable definitions |
| `data.tf` | AWS data sources (e.g., AMIs, availability zones, or existing resources) |
| `vpc.tf` | VPC, subnets, internet/NAT gateways, and route tables |
| `vpc-endpoint.tf` | VPC interface/gateway endpoints for private AWS service access |
| `security_groups.tf` | Security groups and ingress/egress rules |
| `ec2.tf` | EC2 instance resources and related configuration |
| `rds.tf` | Amazon RDS database instance and subnet group configuration |
| `.terraform.lock.hcl` | Provider dependency lock file |

## Prerequisites

* [Terraform](https://developer.hashicorp.com/terraform/downloads) (compatible with the version specified in `versions.tf`)
* [AWS CLI](https://aws.amazon.com/cli/) v2
* An AWS account with IAM permissions for VPC, EC2, RDS, VPC Endpoints, Security Groups, and the S3 backend bucket
* An existing **Amazon S3 bucket** for storing `terraform.tfstate`
* *(If applicable)* An existing EC2 Key Pair in your target AWS region

## 1. Configure AWS CLI

Run `aws configure` in PowerShell to set up your AWS credentials and default region:

```powershell
aws configure
```

When prompted, enter your details:

```text
AWS Access Key ID [None]: <your-access-key-id>
AWS Secret Access Key [None]: <your-secret-access-key>
Default region name [None]: <your-aws-region>
Default output format [None]: json
```

Verify your active AWS identity:

```powershell
aws sts get-caller-identity
```

### Alternative AWS Authentication Options (PowerShell)

**Session Environment Variables**

```powershell
$env:AWS_ACCESS_KEY_ID     = "<your-access-key-id>"
$env:AWS_SECRET_ACCESS_KEY = "<your-secret-access-key>"
$env:AWS_DEFAULT_REGION    = "<your-aws-region>"
```

**Load from a Local `.env` File**

```powershell
Get-Content .env | ForEach-Object {
  if ($_ -match '^\s*([^#][^=]+)=(.*)$') {
    Set-Item -Path "env:$($matches[1].Trim())" -Value $matches[2].Trim()
  }
}
```

## 2. S3 Remote Backend Configuration

1. Ensure the S3 bucket referenced in `versions.tf` already exists in AWS with **Versioning** and **Default Encryption (SSE-S3 or SSE-KMS)** enabled.
2. Confirm the `backend "s3"` block in `versions.tf` matches your bucket, state key path, and region:

   ```hcl
   terraform {
     backend "s3" {
       bucket       = "<your-s3-bucket-name>"
       key          = "<path/to/terraform.tfstate>"
       region       = "<your-aws-region>"
       encrypt      = true
       use_lockfile = true # S3 native state locking (Terraform 1.10+)
     }
   }
   ```

   *(If you use DynamoDB for state locking on an older Terraform version, use `dynamodb_table = "<your-lock-table-name>"` instead of `use_lockfile`.)*

3. If you change the backend bucket, key, or region later, re-initialize with:

   ```powershell
   terraform init -reconfigure
   ```

## 3. Variables Configuration

Check `variables.tf` for all required and optional inputs. To avoid supplying them manually on every command, create a local `terraform.tfvars` file:

```hcl
# Update with the variable names defined in variables.tf
aws_region = "<your-aws-region>"
```

## 4. Terraform Commands

Run these commands from `D:\Microservices\terraform_tfstate`:

### Step-by-Step Execution

1. **Initialize Terraform** (downloads providers and connects to the S3 remote backend):

   ```powershell
   terraform init
   ```

2. **Format `.tf` files** (auto-formats all configuration files to standard HCL style):

   ```powershell
   terraform fmt
   ```

3. **Validate configuration** (checks syntax and internal consistency):

   ```powershell
   terraform validate
   ```

4. **Preview changes** (shows resources that will be created, modified, or destroyed):

   ```powershell
   terraform plan
   ```

5. **Apply infrastructure changes**:

   ```powershell
   terraform apply
   ```

   *(To skip the confirmation prompt: `terraform apply -auto-approve`)*

6. **View managed resources and outputs**:

   ```powershell
   terraform state list
   terraform output
   ```

7. **Destroy all managed resources**:

   ```powershell
   terraform destroy
   ```

   *(This does not delete the S3 backend bucket itself.)*

### Additional Useful Commands

| Command | Purpose |
| :--- | :--- |
| `terraform init -reconfigure` | Re-initialize after changing S3 backend bucket, key, or region |
| `terraform init -upgrade` | Upgrade provider plugins to the latest allowed versions |
| `terraform fmt -check` | Check formatting without modifying files |
| `terraform plan -out=tfplan` | Save the execution plan to a file |
| `terraform apply tfplan` | Apply a previously saved execution plan |
| `terraform show` | Inspect the current state or a saved plan |
| `terraform state show <resource>` | View attributes of a specific resource in state |
