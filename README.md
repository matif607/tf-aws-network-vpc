# Terraform AWS VPC

A Terraform project to provision an AWS VPC with configurable public and private subnets, Internet Gateway, and optional NAT Gateway.

## Prerequisites

### 1. Install AWS CLI

**macOS (using Homebrew)**:
```bash
brew install awscli
```

Verify installation:
```bash
aws --version
```

### 2. Install Terraform

**macOS (using Homebrew)**:
```bash
brew install terraform
```

Verify installation:
```bash
terraform --version
```

### 3. Get AWS Credentials

1. Log in to [AWS Console](https://console.aws.amazon.com)
2. Go to **IAM** → **Users** → Select your user
3. Click **Security Credentials** tab
4. Click **Create Access Key**
5. Copy **Access Key ID** and **Secret Access Key**

⚠️ **Store these securely** – never commit them to Git!

## Setup AWS CLI Configuration

### Option 1: Interactive Setup (Recommended)

```bash
aws configure
```

When prompted, enter:
- **AWS Access Key ID**: Paste your Access Key ID
- **AWS Secret Access Key**: Paste your Secret Access Key
- **Default region**: us-east-1 (or your preferred region)
- **Default output format**: json

This creates `~/.aws/credentials` and `~/.aws/config`

### Option 2: Manual Setup

Create `~/.aws/credentials`:
```
[default]
aws_access_key_id = YOUR_ACCESS_KEY_ID
aws_secret_access_key = YOUR_SECRET_ACCESS_KEY
```

Create `~/.aws/config`:
```
[default]
region = us-east-1
output = json
```

### Verify Configuration

```bash
aws sts get-caller-identity
```

Should output your AWS account info. If successful, Terraform can access AWS.

## How Terraform Uses AWS Credentials

Terraform automatically uses AWS credentials in this order:
1. Environment variables: `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`
2. `~/.aws/credentials` file
3. `~/.aws/config` file
4. IAM roles (for EC2 instances)

Since you configured AWS CLI, Terraform will automatically pick up credentials from `~/.aws/credentials`.

## Project Structure

```
.
├── provider.tf          # AWS provider and version requirements
├── backend.tf           # Remote state backend configuration
├── variables.tf         # Input variables with validation
├── locals.tf            # Local values (computed subnet CIDRs, AZs)
├── vpc.tf               # VPC and subnet resources
├── outputs.tf           # Output values (VPC ID, subnet IDs)
├── terraform.tfvars     # Variable overrides (local only, not committed)
└── .gitignore           # Ignores sensitive files
```

## Quick Start

### 1. Clone the Repository

```bash
git clone git@github.com:matif607/tf-aws-network-vpc.git
cd tf-aws-network-vpc
```

### 2. Initialize Terraform

```bash
terraform init
```

This downloads the AWS provider and initializes the backend.

### 3. Review Variables (Optional)

Edit `terraform.tfvars` to customize:

```hcl
vpc_cidr            = "10.10.0.0/16"
vpc_name            = "prod-vpc"
public_subnet_count = 2
azs                 = ["us-east-1a", "us-east-1b"]
project             = "my-team"
environment         = "prod"
owner               = "John Doe"
owner_email         = "john@example.com"
```

### 4. Validate Configuration

```bash
terraform validate
```

### 5. Review Plan

```bash
terraform plan
```

Shows what will be created. Review for correctness.

### 6. Apply Changes

```bash
terraform apply
```

Type `yes` when prompted. Wait for resources to be created.

### 7. View Outputs

```bash
terraform output
```

Shows VPC ID, subnet IDs, and CIDR blocks.

## Variable Reference

| Variable | Type | Default | Description |
|----------|------|---------|-------------|
| `aws_region` | string | us-east-1 | AWS region |
| `vpc_cidr` | string | 10.0.0.0/16 | VPC CIDR block (validated) |
| `vpc_name` | string | tf-vpc | VPC name tag |
| `azs` | list(string) | [us-east-1a, us-east-1b] | Availability zones |
| `public_subnet_count` | number | 2 | Number of public subnets |
| `tags` | map(string) | {} | Additional tags |
| `project` | string | default project | Project name |
| `environment` | string | dev | Environment name |
| `owner` | string | "" | Owner name |
| `owner_email` | string | "" | Owner email |

## Output Reference

```bash
terraform output vpc_id                # VPC ID
terraform output public_subnet_ids     # List of public subnet IDs
terraform output public_subnet_cidrs   # List of public subnet CIDRs
```

## Destroy Resources

To remove all resources:

```bash
terraform destroy
```

Type `yes` when prompted.

## Next Steps

- Add public subnets with internet access.
- Add private subnets with NAT Gateway.
- Add route tables and route associations.
- Add IAM roles for EC2 instances.

## Resources

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS CLI Documentation](https://docs.aws.amazon.com/cli/)
- [Terraform State Management](https://www.terraform.io/language/state)
