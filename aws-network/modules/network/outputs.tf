output "vpc_id" {
  value = aws_vpc.lab.id
}

output "subnet_ids" {
  value = {
    for key, subnet in aws_subnet.lab :
    key => subnet.id
  }
}

output "public_subnet_ids" {
  value = {
    for key in keys(local.public_subnets) :
    key => aws_subnet.lab[key].id
  }
}

output "private_subnet_ids" {
  value = {
    for key in keys(local.private_subnets) :
    key => aws_subnet.lab[key].id
  }
}