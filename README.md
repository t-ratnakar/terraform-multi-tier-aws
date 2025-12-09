Here is the **ENTIRE README (full detailed version)** in **pure code format** — clean, copy-paste ready for GitHub.

---

# ✅ **FULL README.md (COMPLETE VERSION IN CODE BLOCK)**

```markdown
# Terraform Multi-Tier AWS Infrastructure (Project 2)

Infrastructure-as-Code project using **Terraform** to deploy a **multi-tier architecture on AWS**, including:

- VPC with public & private subnets  
- Internet Gateway + route tables  
- EC2 instance (App/Web tier)  
- RDS MySQL instance (Database tier)  
- Remote Terraform state stored in S3  

This is a resume-friendly project commonly used in DevOps portfolios.

---

## 🚀 Architecture Overview

```

```
             Internet
                 |
        Public Subnets (10.0.1.0/24, 10.0.2.0/24)
                 |
         [ EC2 App Server - Apache ]
                 |
      Private Subnets (10.0.3.0/24, 10.0.4.0/24)
                 |
       [ RDS MySQL - Private Access Only ]
```

```

- **Region:** `us-east-1`
- **VPC CIDR:** `10.0.0.0/16`
- **Public Subnets:** expose EC2 to internet  
- **Private Subnets:** secure RDS with no public access  
- **Security Groups:**
  - EC2 SG → allow HTTP (80) from anywhere  
  - DB SG → allow 3306 only from EC2 SG  

---

## 🧰 Tech Stack

- **Terraform v1.6+**
- **AWS Provider v5.x**
- **AWS Services Used:**
  - EC2, RDS, VPC, Subnets, Route Tables
  - Internet Gateway
  - Security Groups
  - S3 (Terraform remote state)
- **Ubuntu + Apache** (via user_data)

---

## 📂 Folder Structure

```

terraform-multi-tier-app/
├─ modules/
│  ├─ network/      # VPC, subnets, IGW, route tables
│  ├─ compute/      # EC2 instance + app security group
│  └─ database/     # RDS + subnet group + DB SG
└─ envs/
└─ dev/
├─ main.tf            # backend, providers, modules
├─ variables.tf       # variable definitions
├─ terraform.tfvars   # environment values (NOT committed)
└─ user_data.sh       # Apache installation script

```

---

## 🌐 Remote Backend Setup (S3)

Create an S3 bucket manually (example):

```

terraform-state-yourname-001

````

Backend configuration (in `envs/dev/main.tf`):

```hcl
terraform {
  backend "s3" {
    bucket       = "terraform-state-yourname-001"
    key          = "envs/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
````

---

## ⚙️ Example terraform.tfvars (NOT committed)

```hcl
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
azs                  = ["us-east-1a", "us-east-1b"]

ami_id        = "ami-xxxxxx"
instance_type = "t3.micro"

db_engine         = "mysql"
db_engine_version = "8.0"
db_username       = "myappuser"
db_password       = "MySecurePwd123"
```

---

## 🔧 Deployment Steps

### Step 1 — Initialize Terraform

```bash
terraform init
```

### Step 2 — Validate & Plan

```bash
terraform plan
```

### Step 3 — Deploy Infrastructure

```bash
terraform apply
```

After apply, Terraform outputs:

```
app_public_dns = "ec2-xx-xx-xx.compute-1.amazonaws.com"
app_public_ip  = "xx.xx.xx.xx"
db_endpoint    = "project2-db.xxxxxx.us-east-1.rds.amazonaws.com"
```

---

## 🌍 Access the Application

Visit in a browser:

```
http://<app_public_dns>
```

You should see:

* Apache default page, or
* Your custom HTML from `user_data.sh`

Example user_data:

```bash
#!/bin/bash
apt update -y
apt install -y apache2

echo "<h1>Hello from Terraform App Server</h1>" > /var/www/html/index.html
systemctl restart apache2
```

---

## 🧹 Destroy Resources

To tear down everything:

```bash
terraform destroy
```

S3 bucket with Terraform state is **not** destroyed automatically.

---

## 🛠 Troubleshooting

### ❌ EC2 public DNS not loading

Check:

* Public subnet has route:

  ```
  0.0.0.0/0 → Internet Gateway
  ```
* EC2 security group allows:

  ```
  inbound 80/tcp 0.0.0.0/0
  ```
* Apache installed successfully (user_data executed)

### ❌ RDS not connecting

* DB SG allows 3306 from EC2 SG
* Use private endpoint, not public IP

---

## 📌 Resume Highlights

You can describe this project as:

* Built **multi-tier AWS infrastructure** using Terraform modules (network, compute, database)
* Implemented **VPC networking** (public/private subnets, route tables, IGW)
* Automated **EC2 provisioning** with Apache using user-data scripts
* Deployed **secure RDS MySQL** in private subnets, accessible only from EC2
* Configured **remote Terraform backend (S3)** for production-style state management

---

## 🏁 Future Enhancements

* Add Application Load Balancer (ALB)
* Use Auto Scaling Group
* Integrate Secrets Manager for DB credentials
* Add CI/CD using GitHub Actions (`terraform fmt`, `validate`, `plan`)

---

## 👤 Author

* Your Name
* GitHub: [https://github.com/](https://github.com/)<your-username>

```

---

If you want, I can also generate:

✅ A **short README**  
✅ A **GitHub project description**  
✅ A **LinkedIn post describing this project**  

Just tell me!
```
