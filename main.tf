module "vpc" {
  source          = "./modules/vpc"
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "iam" {
  source                   = "./modules/iam"
  task_execution_role_name = var.task_execution_role_name
}

module "alb" {
  source = "./modules/alb"

  alb_name         = var.alb_name
  public_subnets = module.vpc.public_subnet_ids      # ✔ correct
  vpc_id           = module.vpc.vpc_id

  alb_ingress_cidrs = var.alb_ingress_cidrs           # ✔ correct

  listener_port    = var.alb_listener_port
  target_port      = var.container_port               # ✔ ECS container port
  health_check_path = var.health_check_path
}


module "ecs" {
  source = "./modules/ecs"

  cluster_name          = var.ecs_cluster_name
  task_cpu              = var.task_cpu
  task_memory           = var.task_memory
  container_image       = var.container_image
  container_port        = var.container_port
  desired_count         = var.desired_count

  subnet_ids            = module.vpc.private_subnet_ids
  assign_public_ip      = false
  execution_role_arn    = module.iam.task_execution_role_arn
  vpc_id                = module.vpc.vpc_id

  alb_target_group_arn  = module.alb.target_group_arn
  alb_sg_id             = module.alb.alb_sg_id
}
