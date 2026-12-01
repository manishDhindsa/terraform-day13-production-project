output "security_group_info" {
  value = [aws_security_group.my_security_group.id, aws_security_group.my_security_group.tags.Name]
}

