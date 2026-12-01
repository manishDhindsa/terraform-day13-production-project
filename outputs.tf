output "vpc_info" {
  value = module.network.vpc_info
}

output "gateway_info" {
  value = module.network.gateway_info
}

output "route_table_info" {
  value = module.network.route_table_info
}

output "subnet_public_info" {
  value = module.network.subnet_public_info
}

output "subnet_private_info" {
  value = module.network.subnet_private_info
}

output "route_table_association_info" {
  value = module.network.route_table_association_info
}

output "security_group_info" {
  value = module.security.security_group_info
}

output "instance_info" {
  value = module.compute.instance_info
}
