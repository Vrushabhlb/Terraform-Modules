🚀 Terraform Infrastructure as Code (IaC)

This repository contains a modular Terraform Infrastructure as Code (IaC) setup for provisioning AWS resources in an organization-style structure.

📂 Project Structure

- modules/ – Reusable Terraform modules (VPC, EC2, Security Groups, ALB, etc.)
- project-vpc/ – Project to provision a Virtual Private Cloud (VPC) with public & private subnets.
- project-ec2/ – Project to launch EC2 instances by consuming VPC outputs (via remote state).
- project-alb/ (optional) – Project to create Application Load Balancer (ALB) linked to EC2 instances.
- project-rds/ (optional) – Project to provision RDS databases inside private subnets.

Each project uses remote state stored in S3 with DynamoDB for state locking, ensuring collaboration across teams.

🔑 Features

- Reusable Terraform modules for consistent infra provisioning.
- Remote state management (S3 + DynamoDB lock) for team collaboration.
- Separation of concerns – Each project (VPC, EC2, ALB, etc.) is independently manageable.
- Scalable design – Easily extend infra by adding new projects (e.g., RDS, EKS).
- Multi-environment support – Can be extended using workspaces (dev, staging, prod).

⚙️ How it works

- Run terraform apply in project-vpc → provisions VPC & subnets, and stores outputs in S3 remote state.
- Run terraform apply in project-ec2 → fetches VPC outputs via terraform_remote_state and launches EC2 instances.
- Other projects (ALB, RDS, etc.) consume outputs in the same way → creating a loosely coupled but integrated infra.

🚀 Getting Started
# Navigate to project-vpc
cd project-vpc
terraform init
terraform apply

# Navigate to project-ec2
cd project-ec2
terraform init
terraform apply

🏗️ Example Architecture

- VPC → Public & Private Subnets
- EC2 Instances → Deployed in chosen subnets
- ALB → Routes traffic to EC2 instances (optional)
- RDS → Deployed in private subnet (optional)

📌 Best Practices

- Commit .tf files but not .tfstate or *.tfvars with sensitive data.
- Use Terraform Cloud / S3 + DynamoDB for remote state.
- Use Git branching for feature development & code reviews.

👉 This repo is designed as a real-world, organization-level Terraform setup, following best practices for modularity, scalability, and collaboration.
