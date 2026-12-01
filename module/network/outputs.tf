output "vpc_info" {

  value = [aws_vpc.my_vpc.id, aws_vpc.my_vpc.tags.Name]
}

output "gateway_info" {

  value = [aws_internet_gateway.my_gateway.id, aws_internet_gateway.my_gateway.tags.Name]
}

output "route_table_info" {

  value = [aws_route_table.my_route_table.id, aws_route_table.my_route_table.tags.Name]
}

output "subnet_public_info" {

  value = [aws_subnet.my_subnet_public.id, aws_subnet.my_subnet_public.tags.Name]
}

output "subnet_private_info" {

  value = [aws_subnet.my_subnet_private.id, aws_subnet.my_subnet_private.tags.Name]
}

output "route_table_association_info" {

  value = aws_route_table_association.my_association.id
}

