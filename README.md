# AWS Infrastructure Provisioning using Terraform

> Provisioning a production-style AWS infrastructure using Terraform following Infrastructure as Code (IaC) principles.

## Overview

This project demonstrates how to provision AWS infrastructure using **Terraform** instead of manually creating resources through the AWS Console.

The primary objective of this project was not just to learn Terraform syntax, but to understand how real-world cloud infrastructure can be defined, version controlled, reused, and deployed in a repeatable manner.

Everything required for the infrastructure is written as code, making deployments predictable, consistent, and easy to reproduce.

---

## Architecture

The infrastructure created by this project includes:

* Custom VPC
* Public and Private Subnets
* Internet Gateway
* Route Tables
* Security Groups
* EC2 Instance
* SSH Key Pair
* Variables for customization
* Outputs for important resource information

Overall flow:
<img width="996" height="716" alt="image" src="https://github.com/user-attachments/assets/bed7b2ec-185b-46fd-bdfc-027315976e60" />


---

## Project Structure

```
AWS-Infrastructure-Terraform/
│
├── main.tf                 # Main infrastructure configuration
├── provider.tf             # AWS Provider configuration
├── variables.tf            # Input variables
├── terraform.tfvars        # Variable values (local)
├── outputs.tf              # Terraform outputs
├── vpc.tf                  # VPC resources
├── subnet.tf               # Public & Private subnets
├── route-table.tf          # Route tables
├── internet-gateway.tf     # Internet Gateway
├── security-group.tf       # Security Group
├── ec2.tf                  # EC2 instance
├── keypair.tf              # SSH Key Pair
└── README.md
```

*(Your structure may differ slightly depending on how you've organized the files.)*

---

## Technologies Used

* Terraform
* AWS
* Amazon EC2
* Amazon VPC
* Internet Gateway
* Route Tables
* Security Groups
* Git
* GitHub

---

## Prerequisites

Before running this project, ensure you have:

* AWS Account
* IAM User with sufficient permissions
* AWS CLI installed
* Terraform installed
* Git installed

Verify installations:

```bash
terraform -version
aws --version
git --version
```

---

## Configure AWS Credentials

Configure your AWS credentials using AWS CLI.

```bash
aws configure
```

Enter:

```
AWS Access Key ID
AWS Secret Access Key
Default Region
Output Format
```

Terraform automatically uses these credentials.

---

## Clone Repository

```bash
git clone https://github.com/Shubham-Ahire/AWS-Infrastructure-Terraform.git

cd AWS-Infrastructure-Terraform
```

---

## Initialize Terraform

Initialize the working directory.

```bash
terraform init
```

Terraform downloads:

* AWS Provider
* Required plugins
* Dependency information

---

## Validate Configuration

```bash
terraform validate
```

This verifies that the Terraform configuration is syntactically correct.

---

## Format the Code

```bash
terraform fmt
```

This formats Terraform files according to HashiCorp's standard style.

---

## Review Execution Plan

Before creating infrastructure:

```bash
terraform plan
```

This command shows:

* Resources to be created
* Resources to be modified
* Resources to be destroyed

without making any actual changes.

---

## Deploy Infrastructure

Apply the configuration:

```bash
terraform apply
```

Terraform will display the execution plan.

Type:

```
yes
```

to confirm deployment.

---

## Verify Resources

After deployment, verify the resources in AWS Console:

* VPC
* Subnets
* Route Tables
* Internet Gateway
* Security Group
* EC2 Instance

You can also verify using AWS CLI.

<img width="1907" height="743" alt="image" src="https://github.com/user-attachments/assets/40f5b327-82ad-4bf4-bce1-1b12bae565bb" />

<img width="1919" height="686" alt="image" src="https://github.com/user-attachments/assets/da98aa01-639a-443b-8352-53fb8a0eb5b1" />

<img width="1547" height="740" alt="image" src="https://github.com/user-attachments/assets/08c94010-a726-40a2-a943-0d9594598a49" />

---

## Destroy Infrastructure

To avoid unnecessary AWS charges:

```bash
terraform destroy
```

Type:

```
yes
```

Terraform will remove every resource created by this project.

---

## Variables

The project uses variables to make the infrastructure reusable.

Examples include:

| Variable            | Description           |
| ------------------- | --------------------- |
| aws_region          | AWS deployment region |
| vpc_cidr            | VPC CIDR block        |
| public_subnet_cidr  | Public subnet CIDR    |
| private_subnet_cidr | Private subnet CIDR   |
| instance_type       | EC2 instance type     |
| ami_id              | EC2 AMI               |

---

## Outputs

After successful deployment, Terraform displays useful information such as:

* EC2 Public IP
* VPC ID
* Subnet IDs
* Security Group ID

These outputs can be referenced by other Terraform modules if the infrastructure grows.

---

## What I Learned

This project helped me understand much more than writing Terraform code. Some key takeaways include:

* Infrastructure as Code (IaC) concepts
* Terraform workflow (`init`, `plan`, `apply`, `destroy`)
* Resource dependencies
* Variable management
* Outputs
* AWS networking basics
* State management
* Writing modular and maintainable infrastructure code
* Version controlling infrastructure using Git

---

## Possible Improvements

This project can be extended by adding:

* Remote State (S3)
* State Locking (DynamoDB)
* NAT Gateway
* Auto Scaling Group
* Application Load Balancer
* Launch Templates
* IAM Roles
* CloudWatch Monitoring
* Terraform Modules
* GitHub Actions CI/CD
* Multi-Environment Deployment (Dev, Stage, Prod)

---

## Best Practices Followed

* Infrastructure as Code
* Version Controlled Infrastructure
* Reusable Variables
* Separate Resource Files
* Consistent Naming Convention
* Output Management
* Declarative Infrastructure
* Idempotent Deployments

---

## Notes

This repository was built as part of my DevOps learning journey to gain hands-on experience with Terraform and AWS.

The goal was to understand how cloud infrastructure can be managed using code rather than manually configuring resources through the AWS Management Console. While the infrastructure itself is intentionally straightforward, the project reflects the workflow and practices commonly used in real DevOps environments.

---

## Author

**Shubham Ahire**

GitHub:
https://github.com/Shubham-Ahire

---

## License

This project is open-source and available for learning, experimentation, and personal use.
