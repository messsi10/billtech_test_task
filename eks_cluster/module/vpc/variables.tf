variable "vpc_cidr" {
  description = "The CIDR block of the VPC"
  type        = string
}

variable "public_subnets_cidr" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnets_cidr" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
}


variable "availability_zones" {
  description = "AWS availability zones"
  type        = list(string)
}

variable "eks_cluster_name" {
  description = "EKS cluster name"
  type = string
}

