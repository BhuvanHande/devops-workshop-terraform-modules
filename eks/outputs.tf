output "cluster_name" {
  description = "Name to pass to aws eks update-kubeconfig."
  value       = aws_eks_cluster.this.name
}
