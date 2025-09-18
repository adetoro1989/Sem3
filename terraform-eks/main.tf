provider "aws" {
  region = var.region
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.8.4"

  cluster_name    = "bedrock-eks"
  cluster_version = "1.30"
  subnet_ids      = var.subnet_ids
  vpc_id          = var.vpc_id

  eks_managed_node_groups = {
    default = {
      instance_types = ["t3.medium"]
      min_size       = 1
      max_size       = 3
      desired_size   = 2
    }
  }

  manage_aws_auth = true

  aws_auth_users = [
    {
      userarn  = aws_iam_user.developer.arn
      username = "developer"
      groups   = ["dev-readonly"]
    }
  ]
}

output "cluster_name" {
  value = module.eks.cluster_name
}
