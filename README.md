# 3-Tier Architecture on AWS Using Terraform :

This repository contains a **3-Tier Architecture project deployed on AWS using Terraform**. The goal of this project is to understand real-world AWS infrastructure and Infrastructure as Code (IaC) practices.

---

## Project Overview :

                    ┌──────────────────────┐
                    │      Internet        │
                    └─────────┬────────────┘
                              │
                    ┌─────────▼────────────┐
                    │  Internet Gateway     │
                    └─────────┬────────────┘
                              │
        ┌─────────────────────▼─────────────────────┐
        │                  VPC                      │
        │                                            │
        │   ┌──────────────────────────────┐        │
        │   │        Public Subnet           │        │
        │   │                                │        │
        │   │  EC2 – App Server              │        │
        │   │  (Public Access Enabled)       │        │
        │   └───────────────┬────────────────┘        │
        │                   │                         │
        │   ┌───────────────▼────────────────┐        │
        │   │        Private Subnet            │        │
        │   │                                  │        │
        │   │  EC2 – Web Server                │        │
        │   └───────────────┬──────────────────┘        │
        │                   │                         │
        │   ┌───────────────▼────────────────┐        │
        │   │        Private Subnet            │        │
        │   │                                  │        │
        │   │  EC2 – Database Server           │        │
        │   └──────────────────────────────────┘        │
        │                                                │
        └────────────────────────────────────────────────┘


The architecture follows the classic **3-tier model**:

* **Web Tier** – Handles user requests
* **Application Tier** – Processes application logic
* **Database Tier** – Stores data securely in a private network

Terraform is used to provision all AWS resources, and the Terraform state is stored remotely in an **S3 backend**.

---

## Technologies Used :

* Terraform
* AWS (EC2, VPC, Subnets, Internet Gateway, Route Tables, Security Groups)
* S3 (Remote Backend for Terraform State)

---

## Architecture Components :

### 1. VPC

* Custom VPC created using a CIDR block
* Provides isolated networking for all resources

### 2. Subnets

* **Public Subnet** – Hosts the Application Server
* **Private Subnet** – Hosts the Database Server
* **Additional Private Subnet** – Hosts the Web Server

### 3. Internet Gateway & Routing

* Internet Gateway attached to the VPC
* Default route table configured for internet access

### 4. Security Group

Allows the following inbound traffic :

* SSH (22)
* HTTP (80)
* MySQL (3306)

Outbound traffic is allowed to all destinations.

> **Note:** Open access (`0.0.0.0/0`) is used only for learning purposes.

### 5. EC2 Instances

| Tier     | Terraform Resource            | Subnet Type    |
| -------- | ----------------------------- | -------------- |
| Web Tier | `aws_instance.pri-server`     | Private Subnet |
| App Tier | `aws_instance.public-server`  | Public Subnet  |
| DB Tier  | `aws_instance.private-server` | Private Subnet |

All instances use :

* Same AMI
* Same instance type
* Same key pair

---

## Terraform Backend Configuration

Remote backend configuration using S3 :

```hcl
terraform {
  backend "s3" {
    bucket = "3-tier-using-terraform"
    key    = "terraform.tfstate"
    region = "us-west-1"
  }
}
```

---

## File Description

* `main.tf` – Contains all resource definitions (VPC, Subnets, IGW, EC2, Security Groups)
* `variables.tf` – Contains variable declarations
* `terraform.tfvars` – Contains variable values

---

## How to Run This Project

### Step 1: Initialize Terraform

```bash
terraform init
```

### Step 2: Validate Configuration

```bash
terraform validate
```

### Step 3: Apply the Configuration

```bash
terraform apply
```

Type `yes` when prompted.

---

## Output :

After successful execution :

* 1 VPC
* 3 Subnets (1 public, 2 private)
* 1 Internet Gateway
* 1 Security Group
* 3 EC2 Instances

All resources are created successfully using Terraform.

## Screenshots :

![](/img/terra-vpc.png)

![](/img/terra-subnets.png)

![](/img/terra-IGW.png)

![](/img/terra-RT.png)

![](/img/terra-SG.png)

![](/img/terra-K-pair.png)

![](/img/terra-servers.png)

![](/img/terra-s3-bucket.png)
---

## Learning Outcomes :

* Hands-on experience with Terraform
* Understanding AWS networking concepts
* Deploying a real-world 3-tier architecture
* Debugging AWS & Terraform errors

---

## Future Improvements :

* Add NAT Gateway for private subnet internet access
* Add Application Load Balancer (ALB)
* Use Auto Scaling Groups
* Improve security group rules
* Add monitoring using CloudWatch

---

## Author :

**Aditya Kadam** ---> Aspiring AWS & DevOps Engineer

**Email:** adityakadam56738@gmail.com

**Phone:** +91 87674 26755



---



