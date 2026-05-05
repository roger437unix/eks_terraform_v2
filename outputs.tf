output "cluster_name" {
  value = aws_eks_cluster.k8s.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.k8s.endpoint
}