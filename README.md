# AWS Infrastructure Automation using Terraform

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform)
![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws)
![Platform](https://img.shields.io/badge/Platform-AWS-yellow)
![Status](https://img.shields.io/badge/Project-Completed-success)

## Project Overview

This project demonstrates how to provision and manage AWS infrastructure using **Terraform (Infrastructure as Code)**.

The infrastructure was deployed in the AWS Sydney Region (`ap-southeast-2`) using Terraform.

The main objective is to understand AWS networking, infrastructure provisioning, and resource management through Terraform.

## Architecture Diagram

```mermaid
flowchart TB
    Internet((Internet))
    IGW[Internet Gateway]

    subgraph VPC["AWS VPC - 10.0.0.0/16"]
        subgraph Public["Public Subnet - 10.0.1.0/24"]
            RT1[Public Route Table]
            SG[Security Group]
            EC2[EC2 Instance - t3.micro]
        end

        subgraph Private["Private Subnet - 10.0.2.0/24"]
            RT2[Private Route Table]
        end
    end

    Internet --> IGW
    IGW --> RT1
    RT1 --> EC2
    EC2 --- SG
```

**Note:** The private subnet has no Internet route or NAT Gateway configured.

## AWS Services Used

- Amazon VPC
- Public Subnet
- Private Subnet
- Internet Gateway
- Route Tables
- Security Groups
- Amazon EC2
- Amazon EBS (EC2 root volume)

## Infrastructure Details

| Resource | Configuration |
|---|---|
| AWS Region | ap-southeast-2 |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |
| Availability Zone | ap-southeast-2a |
| EC2 Instance | t3.micro |
| Operating System | Amazon Linux 2023 |
| Internet Gateway | Configured |
| Public Route Table | Configured |
| Private Route Table | Configured |

## Project Structure

```text
AWS-Terraform-Infrastructure/
│
├── provider.tf
├── vpc.tf
├── subnet.tf
├── internet-gateway.tf
├── route-table.tf
├── security-group.tf
├── ec2.tf
├── outputs.tf
├── .gitignore
├── .terraform.lock.hcl
├── README.md
│
└── screenshots/
```

## Terraform Workflow

The following Terraform commands were used to deploy the infrastructure:

**1. Initialize Terraform**

```bash
terraform init
```

**2. Format Terraform files**

```bash
terraform fmt
```

**3. Validate configuration**

```bash
terraform validate
```

**4. Review infrastructure changes**

```bash
terraform plan
```

**5. Create AWS resources**

```bash
terraform apply
```

**6. Display Terraform outputs**

```bash
terraform output
```

**7. Destroy AWS resources**

```bash
terraform destroy
```

## Project Screenshots

Screenshots of the actual AWS infrastructure deployment are available in the `screenshots` folder.

### VPC
![VPC](screenshots/04-vpc-created.png)

### Subnets
![Subnets](screenshots/subnets-created.png)

### Internet Gateway
![Internet Gateway](screenshots/internet-gateway-created.png)

### Route Tables
![Route Tables](screenshots/route-tables-created.png)

### Security Group
![Security Group](screenshots/security-group-created.png)

### EC2 Instance
![EC2 Instance](screenshots/ec2-instance-created.png)

### EC2 Linux Testing
![EC2 Linux Testing](screenshots/ec2-linux-testing.png)

## Learning Outcomes

Through this hands-on project, I learned:

- How to create AWS infrastructure using Terraform.
- How to configure VPC and subnets.
- How to configure Internet Gateway and Route Tables.
- How to create and configure Security Groups.
- How to provision EC2 instances using Terraform.
- How to use Terraform init, plan, apply, and destroy.
- How to manage infrastructure code using Git and GitHub.

## Important Security Note

This is a learning project, not a production-ready architecture.

SSH access should be restricted to a trusted IP address instead of allowing access from `0.0.0.0/0`.

AWS credentials and sensitive files should never be committed to GitHub.

## Cleanup

To avoid unnecessary AWS charges, destroy the resources after completing the practice:

```bash
terraform destroy
```

## Author

**Sanjay Deshmukh**

Aspiring DevOps and Cloud Engineer

Hands-on project using AWS, Terraform, Git, and GitHub.