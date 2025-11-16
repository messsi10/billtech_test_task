output "s3_bucket_name" {
  value =  aws_s3_bucket.test_s3_bucket_meleshchyk.bucket
}
output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}