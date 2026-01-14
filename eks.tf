module "eks" {
  source = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name = local.name
  kubernetes_version = "1.30"
  endpoint_public_access = true

  vpc_id = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

#   eks_managed_node_groups = {
#     instance_types = ["c7i-flex.large"]
#     attach_cluster_primary_security_group = true
#   } 
  eks_managed_node_groups = {
    tws-cluster-ng= {
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
    #   ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["t3.small"]
    #   instance_types = ["t3.small"]

      min_size     = 2
      max_size     = 3
      desired_size = 2

      capacity_type = "SPOT"
    }
  }

  tags = {
    Environment = local.env
    Terraform = "true"
  }
}

