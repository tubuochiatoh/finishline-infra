variable "vpc_id" {}

variable "public_subnets" {}

variable "home_cidrs" {
  type = list(string)
}

variable "cluster_name" {
  description = "EKS cluster name"
}