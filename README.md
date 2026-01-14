
.

🚀 Terraform AWS EKS Infrastructure

This project demonstrates end-to-end provisioning of an AWS EKS cluster using Terraform by following real-world DevOps and Infrastructure as Code (IaC) practices.

📌 Project Overview

Created a custom AWS VPC with public, private, and intra subnets

Provisioned Amazon EKS Cluster using Terraform modules

Configured EKS Managed Node Groups

Used Spot instances for cost optimization

Implemented modular and reusable Terraform code

🛠️ Tech Stack

Cloud Provider: AWS

Infrastructure as Code: Terraform

Container Orchestration: Kubernetes (EKS)

Terraform Modules Used:

terraform-aws-modules/vpc/aws

terraform-aws-modules/eks/aws

🏗️ Architecture Overview

VPC

Public Subnets → NAT Gateway

Private Subnets → Worker Nodes

Intra Subnets → EKS Control Plane

EKS

Public API Endpoint (for learning/demo)

Managed Node Group with Auto Scaling

Spot Instances for cost saving

📂 Project Structure

terraform-eks/
├── main.tf
├── vpc.tf
├── eks.tf
├── provider.tf
├── variables.tf
├── locals.tf
├── outputs.tf
├── versions.tf
└── README.md

⚙️ Prerequisites

AWS Account

AWS CLI installed and configured

Terraform ≥ 1.5

kubectl installed

🚀 Deployment Steps
Step 1: Initialize Terraform

terraform init

Step 2: Validate Configuration

terraform validate

Step 3: Review Execution Plan

terraform plan

Step 4: Apply Infrastructure

terraform apply

🔑 Configure kubectl Access

aws eks update-kubeconfig --name <cluster-name> --region <region>
kubectl get nodes

💰 Cost Optimization

Used SPOT instances for EKS worker nodes

Nodes deployed in private subnets

Modular design allows easy scaling and cost control

🧹 Cleanup Resources

terraform destroy

📌 Key Learnings

AWS EKS provisioning using Terraform

Terraform module-based architecture

Kubernetes cluster lifecycle management

Real-world debugging of Terraform, AWS, and networking issues

Handling Windows + Git + Terraform challenges

🚀 Future Enhancements

Enable IRSA (IAM Roles for Service Accounts)

Add EKS add-ons (CoreDNS, kube-proxy, VPC CNI)

Integrate CI/CD pipeline

Add monitoring using Prometheus & Grafana

👨‍💻 Author

Babu Lahade
DevOps / Cloud Engineer (Fresher)
India
