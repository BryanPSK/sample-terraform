# Sample Terraform Project

A basic Terraform project template with AWS provider setup and GitHub Actions CI/CD.

## 📋 Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- AWS Account with appropriate credentials configured
- AWS CLI configured (optional)

## 🚀 Quick Start

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd Sample-terraform
   ```

2. **Initialize Terraform**
   ```bash
   terraform init
   ```

3. **Review the plan**
   ```bash
   terraform plan
   ```

4. **Apply the configuration**
   ```bash
   terraform apply
   ```

## 📁 Project Structure

```
.
├── main.tf           # Main Terraform configuration
├── variables.tf      # Variable definitions
├── outputs.tf        # Output definitions
├── .gitignore        # Git ignore patterns
└── .github/
    └── workflows/
        ├── terraform.yml      # Terraform CI/CD pipeline
        └── security-scan.yml  # Security scanning workflow
```

## 🔧 Configuration

### Variables

- `aws_region` - AWS region (default: us-east-1)
- `environment` - Environment name (default: dev)
- `project_name` - Project name (default: sample-terraform)

### Customization

Create a `terraform.tfvars` file (not tracked in git) to override defaults:

```hcl
aws_region   = "us-west-2"
environment  = "prod"
project_name = "my-project"
```

## 🔒 Security

This project includes automated security scanning:

- **Gitleaks** - Detects secrets and sensitive information
- **tfsec** - Terraform security scanner
- **Checkov** - Infrastructure-as-code security analysis
- **Dependency Review** - Checks for vulnerable dependencies

Security scans run automatically on:
- Every push to main/develop branches
- Every pull request
- Daily at 2 AM UTC

## 🤖 GitHub Actions

### Terraform CI Pipeline
- Format checking
- Terraform initialization
- Validation
- Plan generation
- PR comments with plan details

### Security Scanning
- Secret detection
- Terraform security checks
- IaC compliance scanning
- Dependency vulnerability checks

## 📝 Resources Created

This example creates:
- AWS S3 bucket with versioning enabled
- Default tags applied to all resources

## 🧹 Cleanup

To destroy all created resources:

```bash
terraform destroy
```

## 📄 License

This is a sample project for demonstration purposes.
