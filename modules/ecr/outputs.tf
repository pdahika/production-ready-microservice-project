output "repo_urls" {
  value = aws_ecr_repository.repo[*].repository_url
}
