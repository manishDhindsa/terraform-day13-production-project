output "instance_info" {
  value = [aws_instance.my_instance.id, aws_instance.my_instance.tags.Name]
}
