region          = "ap-south-1"
ecs_cluster_name = "demo-fargate-cluster-2"
container_image = "nginx:latest"
desired_count   = 2
health_check_path = "/"
