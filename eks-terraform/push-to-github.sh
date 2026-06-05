#!/bin/bash
# ================================================
# GitHub Push Script for EKS Terraform Project
# Author: SMDMOHAMMED
# ================================================

set -e

GITHUB_USERNAME="SMDMOHAMMED"
REPO_NAME="eks-cluster-terraform-aws"

echo "================================================"
echo "  EKS Cluster Terraform - GitHub Setup"
echo "  GitHub: $GITHUB_USERNAME"
echo "================================================"
echo ""

# Step 1: Initialize git
echo "[1/5] Initializing git repository..."
git init
git config user.name "$GITHUB_USERNAME"
git config user.email "your-email@example.com"   # <-- Replace with your email

# Step 2: Add all files
echo "[2/5] Adding all files..."
git add .
git status

# Step 3: Initial commit
echo "[3/5] Creating initial commit..."
git commit -m "feat: Add complete EKS Cluster Terraform setup

- VPC with public/private subnets across 2 AZs
- NAT Gateway for private subnet outbound access
- EKS Cluster with managed node group (t3.medium)
- IAM roles: AmazonEKSClusterPolicy, AmazonEKSWorkerNodePolicy,
  AmazonEC2ContainerRegistryReadOnly, AmazonEKS_CNI_Policy
- Nginx test deployment YAML
- Full step-by-step README

Region: ap-south-1 | K8s: 1.30 | Nodes: 1-3"

# Step 4: Set branch to main
echo "[4/5] Setting branch to main..."
git branch -M main

# Step 5: Push to GitHub
echo "[5/5] Pushing to GitHub..."
echo ""
echo "⚠️  Make sure you've created the repo on GitHub first:"
echo "   👉 https://github.com/new"
echo "   Repo name: $REPO_NAME"
echo ""

git remote add origin "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
git push -u origin main

echo ""
echo "✅ Done! Your project is now on GitHub:"
echo "   🔗 https://github.com/$GITHUB_USERNAME/$REPO_NAME"
