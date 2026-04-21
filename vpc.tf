# 1. Name tag
# 2. ipv4 cidr
# 3. tenancy
# 4. tags 

resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr
  instance_tenancy = var.tenancy
  tags = merge(
    var.tags, {
      Name = var.vpc_name
      Project = var.project
      Env = var.environment
      Owner = var.owner
      Owner_contact = var.owner_email
    }
  )
}