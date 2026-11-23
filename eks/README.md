# Workshop EKS module

Create one EKS cluster and one managed node group with two Linux workers. Bring two existing private subnets from different Availability Zones in one VPC, with DNS support and outbound access for EKS and ECR. Use an approved IAM identity with permissions to provision the cluster, worker group, and their roles.

```hcl
module "eks" {
  source = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//eks?ref=eks-module"

  cluster_name        = "workshop-team-01"
  subnet_ids          = ["subnet-REPLACE_FIRST", "subnet-REPLACE_SECOND"]
  public_access_cidrs = ["203.0.113.10/32"]
}
```

Replace the subnet IDs and example CIDR with your assigned subnet IDs and current public IPv4 address. Configure the AWS provider for the lab account and Region. Run `terraform init`, review `terraform plan`, then run `terraform apply`.

With credentials for the cluster creator, connect and check the workers:

```bash
aws eks update-kubeconfig --region YOUR_REGION --name workshop-team-01
kubectl get nodes
```

The EKS cluster and EC2 workers incur charges. Review and run `terraform destroy` from the same Terraform configuration when the lab ends.
