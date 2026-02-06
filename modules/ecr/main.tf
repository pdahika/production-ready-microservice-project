resource "aws_ecr_repository" "repo" {
  count = length(var.repositories)

  name = var.repositories[count.index]

  image_scanning_configuration {
    scan_on_push = true
  }
}
