variable "alb_name" {
  type = string
}

variable "public_subnets" {
  type = list(string)
}

variable "vpc_id" {
  type = string
}

variable "alb_ingress_cidrs" {
  type = list(string)
}

variable "listener_port" {
  type = number
}

variable "target_port" {
  type = number
}

variable "health_check_path" {
  type = string
}
