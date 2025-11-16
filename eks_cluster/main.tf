terraform{
    required_providers{
        aws = {
            source = "hashicorp/aws"
            version = "6.21.0"
        }
    }
}
provider "aws" {
    region =  "eu-central-1"
}

resource "aws_s3_bucket" "test_s3_bucket_meleshchyk" {
  bucket = "test-s3-bucket-meleshchyk"

  tags = {
    Name        = "My test bucket"
    Environment = "Dev"
  }
}
resource "aws_s3_bucket_lifecycle_configuration" "clean_7_days" {
  bucket = aws_s3_bucket.test_s3_bucket_meleshchyk.id

  rule {
    id     = "delete-after-7-days"
    status = "Enabled"

    expiration {
      days = 7
    }
  }
}

module "vpc" {
  source = "./module/vpc"

  vpc_cidr             = var.vpc_cidr
  public_subnets_cidr  = var.public_subnet_cidr
  private_subnets_cidr = var.private_subnet_cidr
  availability_zones   = var.availability_zones
  eks_cluster_name     = var.eks_cluster_name
}


module "eks" {
  source = "./module/eks"

  region           = var.region
  eks_cluster_name = var.eks_cluster_name         # Name of the EKS cluster to create
  cluster_version  = var.cluster_version          # Kubernetes version for the EKS control plane
  vpc_id           = module.vpc.vpc_id            # Use VPC ID output from the VPC module
  subnet_id        = module.vpc.private_subnet_ids # Use private subnet IDs from the VPC module
  node_groups      = var.node_groups             # Map of node group configurations to launch worker nodes
}