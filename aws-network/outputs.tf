output "vpc_id" {
  value = module.network.vpc_id
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

output "subnet_a_id" {
  value = module.network.subnet_ids["a"]
}

output "subnet_b_id" {
  value = module.network.subnet_ids["b"]
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}