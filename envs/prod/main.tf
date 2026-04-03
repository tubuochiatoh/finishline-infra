provider "aws" {
  region = var.region
}

module "vpc" {
  source = "../../modules/vpc"
}

module "alb" {
  source            = "../../modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
}

# # IAM roles omitted here for brevity but should be defined

module "eks" {
  source             = "../../modules/eks"
  private_subnet_ids = module.vpc.private_subnet_ids
  //cluster_role_arn   = aws_iam_role.eks_cluster.arn
  //node_role_arn      = aws_iam_role.eks_nodes.arn
}

module "jumphost" {
  source         = "../../modules/jumphost"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnet_ids
  home_cidrs     = var.home_cidrs
  cluster_name   = module.eks.cluster_name
}

resource "aws_eks_access_entry" "jumphost" {
  cluster_name  = module.eks.cluster_name
  principal_arn = module.jumphost.jumphost_role_arn
  type          = "STANDARD"
}

resource "aws_eks_access_policy_association" "jumphost_admin" {
  cluster_name  = module.eks.cluster_name
  principal_arn = module.jumphost.jumphost_role_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }
}