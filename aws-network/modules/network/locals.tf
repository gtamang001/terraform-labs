locals {
  name_prefix = var.project_name

  common_tags = {
    Environment = var.environment
  }

  public_subnets = {
    for key, subnet in var.subnets :
    key => subnet if subnet.public
  }

  private_subnets = {
    for key, subnet in var.subnets :
    key => subnet if !subnet.public
  }
}