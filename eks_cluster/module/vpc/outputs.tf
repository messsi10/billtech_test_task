output "vpc_id" {
    description = "VPC ID"
    value = module.eks_vpc.vpc_id
}

output "public_subnet_ids" {
    description = "Public subnet IDs"
    value = [aws_subnet.public_subnet.id]
}
output "private_subnet_ids" {
    description = "Private subnet IDs"
    value = [for subnet in aws_subnet.private_subnet : subnet.id]
}