module "networking" {
  source = "../../modules/networking"

  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  azs                  = var.azs
}

module "iam" {
  source      = "../../modules/iam"
  environment = var.environment
}

module "kms" {
  source      = "../../modules/kms"
  environment = var.environment
}

module "security" {
  source      = "../../modules/security"
  environment = var.environment
  vpc_id      = module.networking.vpc_id
}

module "eks" {
  source = "../../modules/eks"

  environment              = var.environment
  cluster_name             = var.cluster_name
  cluster_role_arn         = module.iam.eks_cluster_role_arn
  node_role_arn            = module.iam.eks_node_role_arn
  private_subnet_ids       = module.networking.private_subnet_ids
  cluster_security_group_id = module.security.eks_cluster_sg_id
  node_security_group_id    = module.security.eks_nodes_sg_id
  kms_key_arn              = module.kms.kms_key_arn

  allowed_public_access_cidrs = var.allowed_public_access_cidrs
}

module "ecr" {
  source       = "../../modules/ecr"
  repositories = local.microservice_repos
}
