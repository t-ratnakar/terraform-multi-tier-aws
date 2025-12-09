# Terraform Multi-Tier AWS Infrastructure

## 🚀 Overview
- Deploys a multi-tier architecture on AWS using Terraform:
  - VPC
  - Public & private subnets
  - Internet Gateway + Route Tables
  - EC2 (Web/App tier)
  - RDS MySQL (Database tier)
- Remote backend stored in S3 with locking.

---

## 🏗 Architecture Summary
- **Region:** us-east-1
- **VPC CIDR:** 10.0.0.0/16
- **Public Subnets:** 10.0.1.0/24, 10.0.2.0/24  
- **Private Subnets:** 10.0.3.0/24, 10.0.4.0/24  
- **EC2:** Ubuntu + Apache via user_data  
- **RDS:** MySQL 8.0, deployed in private subnets  
- **Security Groups:**
  - EC2 SG → Allow HTTP (80) from anywhere  
  - RDS SG → Allow 3306 only from EC2 SG  

---

## 📁 Folder Structure
