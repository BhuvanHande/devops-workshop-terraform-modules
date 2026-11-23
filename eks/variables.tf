variable "cluster_name" {
  description = "Unique EKS cluster name for the workshop team."
  type        = string
}

variable "subnet_ids" {
  description = "Existing private subnets in the same VPC and at least two Availability Zones."
  type        = list(string)

  validation {
    condition     = length(distinct(var.subnet_ids)) >= 2
    error_message = "Provide at least two distinct subnet IDs in different Availability Zones."
  }
}

variable "public_access_cidrs" {
  description = "IPv4 CIDRs allowed to reach the public Kubernetes API endpoint."
  type        = list(string)

  validation {
    condition = length(var.public_access_cidrs) > 0 && alltrue([
      for cidr in var.public_access_cidrs : can(cidrnetmask(cidr)) && !endswith(cidr, "/0")
    ])
    error_message = "Provide one or more restricted IPv4 CIDRs, such as your public IPv4 address with /32."
  }
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version. Leave null to use the AWS default."
  type        = string
  default     = null
}

variable "instance_type" {
  description = "x86-64 EC2 instance type for the managed nodes."
  type        = string
  default     = "t3.medium"
}
