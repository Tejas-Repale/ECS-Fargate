output "cluster_name" {
  description = "Name of ECS cluster"
  value       = aws_ecs_cluster.this.name
}

output "service_name" {
  description = "Name of ECS service"
  value       = aws_ecs_service.this.name
}

output "ecs_service_sg_id" {
  description = "Security group ID for ECS service"
  value       = aws_security_group.ecs_service_sg.id
}
