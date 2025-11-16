variable "region" {
  description = "Aws region"
  type = string
  default = "eu-central-1"
}

variable "vpc_id" {
  description = "VPC for EKS"
  type = string
}

variable "subnet_id" {
  description = "Subnet ID"
  type = list(string)
}

variable "eks_cluster_name" {
  description = "EKS Cluster Name"
  type = string
}

variable "cluster_version" {
  description = "EKS Cluster Version"
  type = string
}

variable "node_groups" {
  description = "EKS node group"

  type = map(object({
    instance_types = list(string)
    capacity_type  = string
    scaling_config = object({
      desired_size = number
      max_size     = number
      min_size     = number
    })
  }))
}