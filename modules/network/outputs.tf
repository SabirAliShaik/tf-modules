output "vpc_id" {
  value = aws_vpc.tf-modules.id
}

output "public_subnet_ids" {
  value = aws_subnet.Public-Subnet[*].id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.default.id
}

output "private_subnet_ids" {
  value = aws_subnet.Private-Subnet[*].id
}

output "public_subnet_id_1" {
  value = aws_subnet.Public-Subnet[0].id
}

output "vpc_name" {
  value = var.vpc_name
}

output "environment" {
  value = var.environment
}
