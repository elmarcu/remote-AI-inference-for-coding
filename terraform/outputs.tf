output "asg_name" {
  value = aws_autoscaling_group.llm.name
}

output "vpc_id" {
  value = aws_vpc.llm.id
}
