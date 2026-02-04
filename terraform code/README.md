# Terraform + EC2 + Strapi Setup

This project demonstrates **end-to-end provisioning of an AWS EC2 instance using Terraform modules**, generating a `.pem` key, and running a **Strapi CMS application** on the EC2 instance.  

The project is structured using **Terraform modules**, making it reusable and scalable.

---

🎥 **Loom Video Walkthrough:**  
https://www.loom.com/share/c773c325e6604df0a09e24c7a9abc1e9

---

## 🔹 Project Structure

terraform-strapi-ec2/
├── main.tf # Root Terraform configuration
├── variables.tf # Root-level variables
├── outputs.tf # Root-level outputs
├── provider.tf # AWS provider configuration
├── terraform.tfvars # Terraform variables
├── README.md
└── modules/
└── ec2/
├── main.tf # EC2 resources (instance, SG, key)
├── variables.tf # EC2 module variables
└── outputs.tf # EC2 module outputs


---

## 🔹 Features

- Terraform **module-based EC2 provisioning**
- Automatic **SSH key (`.pem`) generation** managed by Terraform
- **Security Group** with SSH (22) and Strapi (1337) ports open
- EC2 instance running **Amazon Linux 2**
- **Strapi CMS** installed and accessible publicly
- Clean separation of **Terraform infra** and **application code**
- Git repo setup for both infra and app

---

## 🔹 Prerequisites

- AWS Account
- Terraform >= 1.3
- Git installed
- Windows/Linux/Mac with SSH capability
- Internet connection

---

## 🔹 Setup Instructions

### 1️⃣ Clone Terraform Repo

git clone https://github.com/<your-username>/terraform-strapi-ec2.git
cd terraform-strapi-ec2

2️⃣ Initialize Terraform
terraform init

---

3️⃣ Apply Terraform to Provision EC2
terraform apply

Type yes when prompted

Terraform outputs public IP of EC2

.pem key is generated in modules/ec2/strapi-key.pem (DO NOT PUSH TO GIT)

---

4️⃣ Connect to EC2 via SSH

Linux/Mac:

chmod 400 modules/ec2/strapi-key.pem
ssh -i modules/ec2/strapi-key.pem ec2-user@<EC2_PUBLIC_IP>


Windows (CMD/PowerShell):

icacls modules\ec2\strapi-key.pem /inheritance:r
icacls modules\ec2\strapi-key.pem /grant:r %username%:R
ssh -i modules\ec2\strapi-key.pem ec2-user@<EC2_PUBLIC_IP>

---

5️⃣ Install Node.js on EC2
sudo yum update -y
curl -fsSL https://rpm.nodesource.com/setup_18.x | sudo bash -
sudo yum install -y nodejs
sudo yum groupinstall "Development Tools" -y


Verify:
node -v
npm -v

---

6️⃣ Install and Run Strapi
npx create-strapi-app my-strapi --quickstart

Access Strapi on your browser:

http://<EC2_PUBLIC_IP>:1337


Stop Strapi if needed: CTRL + C

🔹 Git Workflow
Terraform Repo
git init
git add .
git commit -m "Terraform EC2 module for Strapi"
git push -u origin main

Strapi App Repo (on EC2)
cd my-strapi
git init
git add .
git commit -m "Initial Strapi app setup"
git push -u origin main