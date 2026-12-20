# AWS Terraform Infrastructure Project

## Project Overview

This project demonstrates how to create and manage AWS infrastructure using Terraform (Infrastructure as Code).

The infrastructure is created in the AWS Sydney Region (ap-southeast-2).

## AWS Services Used

- Amazon VPC
- Public Subnet
- Private Subnet
- Internet Gateway
- Route Tables
- Security Group
- Amazon EC2
- Amazon EBS

## Project Architecture

The project includes:

1. One VPC
2. One Public Subnet
3. One Private Subnet
4. One Internet Gateway
5. Public and Private Route Tables
6. Security Group
7. Amazon Linux EC2 Instance
8. EBS Root Volume

## Terraform Files

- provider.tf – AWS Provider Configuration
- vpc.tf – VPC Configuration
- subnet.tf – Public and Private Subnets
- internet-gateway.tf – Internet Gateway
- route-table.tf – Route Tables and Associations
- security-group.tf – Security Group Rules
- ec2.tf – EC2 Instance Configuration
- outputs.tf – Terraform Outputs
- .gitignore – Files excluded from Git

## Terraform Commands

Initialize Terraform:

    terraform init

Format Terraform files:

    terraform fmt

Validate configuration:

    terraform validate

Preview infrastructure changes:

    terraform plan

Create infrastructure:

    terraform apply

Display outputs:

    terraform output

Destroy infrastructure:

    terraform destroy

## Screenshots

Screenshots of the AWS infrastructure are available in the screenshots folder.

## Learning Outcomes

- Understanding AWS Networking
- Creating AWS resources using Terraform
- Understanding Infrastructure as Code (IaC)
- Configuring EC2 and EBS
- Managing Terraform resources
- Working with Git and GitHub

## Author

Sanjay Deshmukh

Hands-on AWS and Terraform Learning Project.