output "public_instance_ids" {
  value = aws_instance.Public-Server.*.id
}

output "private_instance_ids" {
  value = aws_instance.Private-Server.*.id
}
