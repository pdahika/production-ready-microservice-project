variable "environment" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "cluster_role_arn" {
  type = string
}

variable "node_role_arn" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "cluster_security_group_id" {
  type = string
}

variable "node_security_group_id" {
  type = string
}

variable "kms_key_arn" {
  type = string
}

variable "allowed_public_access_cidrs" {
  type = list(string)
}
