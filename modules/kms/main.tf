resource "aws_kms_key" "eks" {
  description             = "KMS key for EKS secrets encryption"
  deletion_window_in_days = 7

  tags = {
    Name = "${var.environment}-eks-kms-key"
  }
}

resource "aws_kms_alias" "eks" {
  name          = "alias/${var.environment}-eks-kms"
  target_key_id = aws_kms_key.eks.key_id
}
