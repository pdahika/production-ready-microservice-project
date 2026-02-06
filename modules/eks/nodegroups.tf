resource "aws_eks_node_group" "system" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.environment}-system-ng"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.private_subnet_ids

  scaling_config {
    desired_size = 1
    max_size     = 2
    min_size     = 1
  }

  instance_types = ["t3.medium"] #change this if needed
  capacity_type  = "ON_DEMAND"

  labels = {
    nodegroup = "system"
  }

  tags = {
    Name = "${var.environment}-system-ng"
  }
}

resource "aws_eks_node_group" "apps" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.environment}-apps-ng"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.private_subnet_ids

  scaling_config {
    desired_size = 2
    max_size     = 4
    min_size     = 1
  }

  instance_types = ["t3.medium"] #change this if needed
  capacity_type  = "ON_DEMAND"

  labels = {
    nodegroup = "apps"
  }

  tags = {
    Name = "${var.environment}-apps-ng"
  }
}
