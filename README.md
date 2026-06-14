# AWS Infrastructure Automation with Terraform

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to automate AWS infrastructure deployment.

## Architecture

* VPC
* Public Subnet
* Internet Gateway
* Route Table
* Security Group
* EC2 Instance

## Technologies Used

* Terraform
* AWS
* EC2
* VPC
* Security Groups
* Git
* GitHub

## Project Structure

```text
terraform-aws-infra-automation/
│
├── modules/
│   ├── vpc/
│   ├── security_group/
│   └── ec2/
│
├── main.tf
├── provider.tf
├── outputs.tf
├── README.md
└── .gitignore
```

## Terraform Commands

```bash
terraform init
terraform validate
terraform plan
terraform apply
terraform destroy
```

## Features

* Modular Terraform Architecture
* AWS Infrastructure Automation
* Reusable Terraform Modules
* Infrastructure as Code (IaC)
* Version Control with GitHub

## Learning Outcomes

* Terraform Modules
* AWS Networking
* Security Group Configuration
* EC2 Provisioning
* Infrastructure Automation
* Git and GitHub Workflow

