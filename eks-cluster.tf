module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  version         = "20.8.4"
  cluster_name    = local.cluster_name
  cluster_version = var.kubernetes_version
  subnet_ids      = module.vpc.private_subnets
  ###fix connect ####
  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true
  enable_irsa = true
  enable_cluster_creator_admin_permissions = true
  tags = {
    cluster = "demo"
  }

  vpc_id = module.vpc.vpc_id
  access_entries = {
  eks_admin = {
    principal_arn = "arn:aws:iam::637288005236:user/eks-admin"

    policy_associations = {
      admin = {
        policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
        access_scope = {
          type = "cluster"
        }
      }
    }
  }
}

  eks_managed_node_group_defaults = {
    ami_type               = "AL2_x86_64"
    instance_types         = ["t3.small"]

  }

  eks_managed_node_groups = {

    node_group = {
      min_size     = 2
      max_size     = 6
      desired_size = 2
    }
  }
}

