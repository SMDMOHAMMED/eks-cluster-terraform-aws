# 🚀 EKS Cluster Build Using Terraform (AWS)

> **Automate Everything, Document Everything, Repeatable is Scalable!**

[![Terraform](https://img.shields.io/badge/Terraform-≥1.3.0-7B42BC?logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-EKS-FF9900?logo=amazon-aws)](https://aws.amazon.com/eks/)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-1.30-326CE5?logo=kubernetes)](https://kubernetes.io/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

A fully automated, production-grade **Amazon EKS Cluster** provisioned with **Terraform** — following infrastructure-as-code best practices. This project provisions a complete Kubernetes environment on AWS including VPC networking, IAM roles, and managed node groups.

---

## 📐 Architecture Overview

```
                        ┌─────────────────────────────────┐
                        │           AWS Cloud              │
                        │  ┌───────────────────────────┐  │
                        │  │         VPC               │  │
                        │  │  ┌──────────┬──────────┐  │  │
                        │  │  │ Public   │ Public   │  │  │
                        │  │  │ Subnet   │ Subnet   │  │  │
                        │  │  │  AZ-1a   │  AZ-1b   │  │  │
                        │  │  └────┬─────┴─────┬────┘  │  │
                        │  │  ┌────┴─────┬─────┴────┐  │  │
                        │  │  │ Private  │ Private  │  │  │
                        │  │  │ Subnet   │ Subnet   │  │  │
                        │  │  │ EKS Nodes│ EKS Nodes│  │  │
                        │  │  └──────────┴──────────┘  │  │
                        │  └───────────────────────────┘  │
                        │         EKS Control Plane        │
                        └─────────────────────────────────┘
```

---

## 📁 Project Structure

```
eks-terraform/
├── main.tf                    # Root module - calls all sub-modules
├── variables.tf               # Input variable definitions
├── outputs.tf                 # Output values
├── provider.tf                # AWS & Kubernetes provider config
├── terraform.tfvars           # Variable values (customize here)
├── nginx-deployment.yaml      # Test application deployment
├── .gitignore
└── modules/
    ├── vpc/                   # VPC, Subnets, IGW, NAT, Routes
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    ├── iam/                   # IAM Roles & Policy Attachments
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── eks/                   # EKS Cluster & Node Group
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

---

## ✅ Prerequisites

| Tool | Version | Install |
|------|---------|---------|
| Terraform | ≥ 1.3.0 | [terraform.io](https://developer.hashicorp.com/terraform/install) |
| AWS CLI | ≥ 2.x | [aws.amazon.com](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) |
| kubectl | ≥ 1.28 | [kubernetes.io](https://kubernetes.io/docs/tasks/tools/) |

**AWS IAM Permissions Required:**
- `AmazonEKSClusterPolicy`
- `AmazonEKSWorkerNodePolicy`
- `AmazonEC2ContainerRegistryReadOnly`
- `AmazonEKS_CNI_Policy`

---

## 🚀 Step-by-Step Deployment

### STEP-1: Create Project Structure
```bash
mkdir eks-terraform && cd eks-terraform
touch main.tf variables.tf outputs.tf provider.tf terraform.tfvars
```

### STEP-2: Configure AWS Provider
```bash
# Set your AWS credentials
aws configure
# Enter: Access Key, Secret Key, Region (ap-south-1), Output format (json)
```

### STEP-3: Create VPC for EKS
VPC with:
- Public subnets (for Load Balancers)
- Private subnets (for Worker Nodes)
- NAT Gateway (for outbound internet from private subnets)
- Internet Gateway

### STEP-4: Create IAM Roles
Required policies attached:
- `AmazonEKSClusterPolicy` → EKS Control Plane
- `AmazonEKSWorkerNodePolicy` → Worker Nodes
- `AmazonEC2ContainerRegistryReadOnly` → Pull images from ECR
- `AmazonEKS_CNI_Policy` → Pod networking (VPC CNI)

### STEP-5: Create EKS Cluster
EKS control plane + managed node group with:
- `desired_size = 2`
- `min_size = 1`
- `max_size = 3`
- `instance_types = ["t3.medium"]`

### STEP-6: Create Node Group
Worker nodes deployed in private subnets across multiple AZs.

### STEP-7: Initialize Terraform
```bash
terraform init
```

### STEP-8: Validate Configuration
```bash
terraform validate
```

### STEP-9: Preview Infrastructure
```bash
terraform plan
```
> ✅ Check & format your code before applying

### STEP-10: Deploy EKS Cluster
```bash
terraform apply -auto-approve
```
> 🎉 This will create your EKS cluster on AWS!

### STEP-11: Configure kubectl
```bash
aws eks update-kubeconfig --region ap-south-1 --name my-eks-cluster
```
> Connect kubectl to EKS

### STEP-12: Verify Cluster
```bash
kubectl get nodes
kubectl get pods -A
```

### STEP-13: Deploy Test Application
```bash
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --port=80 --type=LoadBalancer
kubectl get pods
kubectl get nodes
```

### STEP-14: Destroy Infrastructure (Optional)
```bash
terraform destroy -auto-approve
```
> ⚠️ Tears down all resources

---

## ⚙️ Configuration

Edit `terraform.tfvars` to customize:

```hcl
aws_region          = "ap-south-1"       # Your AWS region
cluster_name        = "my-eks-cluster"   # Cluster name
cluster_version     = "1.30"             # Kubernetes version
node_instance_types = ["t3.medium"]      # Node instance type
node_desired_size   = 2                  # Number of nodes
node_min_size       = 1
node_max_size       = 3
```

---

## 🔒 IAM Policies for EKS

| Policy | Purpose |
|--------|---------|
| `AmazonEKSClusterPolicy` | EKS Control Plane & Nodes |
| `AmazonEKSWorkerNodePolicy` | Worker node registration |
| `AmazonEC2ContainerRegistryReadOnly` | Pull images from ECR |
| `AmazonEKS_CNI_Policy` | VPC CNI pod networking |

---

## 📋 Common Interview Topics

- **EKS Control Plane** vs **Worker Node** separation
- **Managed Node Group** vs Self-Managed
- **IRSA** (IAM Roles for Service Accounts)
- **Security Groups** — Cluster vs Node vs Pod
- **Managed Node Group** vs **Worker Node** Role
- **VPC CNI** — How pods get VPC IPs

---

## 📦 Recommended Add-ons

| Add-on | Purpose |
|--------|---------|
| AWS Load Balancer Controller | Kubernetes Ingress/NLB |
| Cluster Autoscaler | Auto scale nodes |
| External DNS | Route53 DNS management |
| Metrics Server | HPA support |
| EBS CSI Driver | Persistent volumes |
| Prometheus & Grafana | Monitoring |

---

## 🔑 Important Notes

- Store Terraform state remotely (S3 + DynamoDB)
- Use separate workspaces for `Dev/UAT/Prod`
- Enable IAM Roles for Service Accounts (**IRSA**)
- Use private subnets for worker nodes
- Always run `terraform init`, validate, and plan before apply

---

## 👤 Author

**SMDMOHAMMED**  
🔗 GitHub: [github.com/SMDMOHAMMED](https://github.com/SMDMOHAMMED)

---

## 📄 License

MIT License — free to use, modify, and distribute.
