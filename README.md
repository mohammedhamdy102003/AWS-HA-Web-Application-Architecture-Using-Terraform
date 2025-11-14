# AWS Highly Available Web Application Architecture using Terraform

This project deploys a highly available and scalable web application architecture on AWS using Terraform.  
The architecture includes:

- **VPC** with public and private subnets across **two Availability Zones (AZs)**
- **Internet Gateway (IGW)** for public traffic
- **NAT Gateway** to allow private instances to access the internet
- **Jump Server / Bastion Host** in the public subnet for secure SSH access
- **Auto Scaling Group (ASG)** running web servers in private subnets
- **Application Load Balancer (ALB)** to distribute traffic
- **IAM Role + S3 Access Policy** for the application servers
- **S3 bucket** for backup/storage

---

## 📌 Architecture Diagram



```md
![Architecture](the architecure.PNG)

project/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── vpc.tf
├── security_groups.tf
├── launch_template.tf
├── autoscaling.tf
├── iam_s3.tf
├── s3.tf
├── alb_listener.tf
│
└── README.md

🚀 What This Project Creates
1️⃣ Networking Layer

VPC

2× Public Subnets

2× Private Subnets

Internet Gateway

NAT Gateway

Public & Private Route Tables

2️⃣ Compute Layer

Jump server in the public subnet

Auto Scaling Group (ASG) with Launch Template

EC2 Instances running a Python web server

IAM Instance Profile for S3 access

3️⃣ Security Layer

Security Group for Bastion (SSH)

Security Group for ASG instances (HTTP + SSH from Bastion)

Security Group for ALB

4️⃣ Storage

S3 bucket with versioning enabled

5️⃣ Load Balancing

Application Load Balancer

Target Group

Listener on port 80

⚙️ How to Deploy

Ensure AWS CLI is configured:

aws configure


Initialize Terraform:

terraform init


Validate:

terraform validate


Preview:

terraform plan


Deploy:

terraform apply
🧪 Testing

After deployment, Terraform outputs the ALB DNS name:

alb_dns_name = <your-load-balancer-dns>

👨‍💻 Author

Mohamed Hamdy – DevOps Engineer

