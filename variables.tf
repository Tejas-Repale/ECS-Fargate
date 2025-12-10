# Region & Networking

variable "region" {
  description = "AWS region"
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "Public subnets mapped to AZs"
  type        = map(string)
  default = {
    "ap-south-1a" = "10.0.1.0/24"
    "ap-south-1b" = "10.0.2.0/24"
  }
}

variable "private_subnets" {
  description = "Private subnets mapped to AZs"
  type        = map(string)
  default = {
    "ap-south-1a" = "10.0.11.0/24"
    "ap-south-1b" = "10.0.12.0/24"
  }
}


# ALB Configuration


variable "alb_name" {
  description = "Name of the Application Load Balancer"
  default     = "ecs-private-alb"
}

variable "alb_listener_port" {
  description = "Port for ALB listener"
  default     = 80
}

variable "alb_ingress_cidrs" {
  description = "CIDR blocks allowed to access ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "health_check_path" {
  description = "Path for ALB health checks"
  default     = "/"
}


# ECS / Fargate Configuration


variable "ecs_cluster_name" {
  description = "ECS Cluster Name"
  default     = "fargate-private-cluster"
}

variable "task_execution_role_name" {
  description = "IAM Role for ECS Task Execution"
  default     = "ecsTaskExecutionRole"
}

variable "task_cpu" {
  description = "Task CPU units"
  default     = "256"
}

variable "task_memory" {
  description = "Task memory"
  default     = "512"
}

variable "container_image" {
  description = "Container image to run inside ECS Task"
  default     = "nginx:latest"
}

variable "container_port" {
  description = "Container port to expose"
  default     = 80
}

variable "desired_count" {
  description = "Number of ECS tasks to run"
  default     = 1
}
