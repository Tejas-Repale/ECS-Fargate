variable "cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "task_cpu" {
  description = "Fargate task CPU units"
  type        = string
}

variable "task_memory" {
  description = "Fargate task memory (MB)"
  type        = string
}

variable "container_image" {
  description = "Container image"
  type        = string
}

variable "container_port" {
  description = "Container port to expose"
  type        = number
}

variable "desired_count" {
  description = "Desired task count"
  type        = number
}

variable "subnet_ids" {
  description = "Subnets for ECS service"
  type        = list(string)
}

variable "assign_public_ip" {
  description = "Assign public IP to tasks"
  type        = bool
  default     = true
}

variable "execution_role_arn" {
  description = "ECS task execution role ARN"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "alb_target_group_arn" {
  description = "ARN of ALB target group"
  type        = string
}

variable "alb_sg_id" {
  description = "Security group ID of ALB"
  type        = string
}
