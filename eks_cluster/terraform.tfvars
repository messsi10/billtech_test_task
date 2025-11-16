region = "eu-central-1"

vpc_cidr = "10.0.0.0/16"

availability_zones = [
  "eu-central-1a",
  "eu-central-1b"
]

private_subnet_cidr = [
  "10.0.1.0/24",
  "10.0.2.0/24"  # Add this second private subnet CIDR
]

public_subnet_cidr = [
  "10.0.10.0/24"
]

eks_cluster_name = "my-eks-cluster-meleshchyk"

cluster_version = "1.29"

node_groups = {
  default = {
    capacity_type  = "ON_DEMAND"
    instance_types = ["t3.micro"]
    scaling_config = {
      desired_size = 2
      max_size     = 3
      min_size     = 1
    }
  }
}