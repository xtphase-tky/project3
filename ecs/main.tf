resource "aws_ecs_cluster" "cluster" {
  name = "smart-cluster"
}

resource "aws_ecs_task_definition" "task" {
  family                   = "worker"
  requires_compatibilities = ["FARGATE"]
  network_mode            = "awsvpc"
  cpu                     = "256"
  memory                  = "512"

  container_definitions = jsonencode([
    {
      name  = "worker"
      image = "nginx"
      essential = true
    }
  ])
}

resource "aws_ecs_service" "service" {
  name            = "worker-service"
  cluster         = aws_ecs_cluster.cluster.id
  task_definition = aws_ecs_task_definition.task.arn
  launch_type     = "FARGATE"

  desired_count = 1

  network_configuration {
    subnets = var.private_subnets
    assign_public_ip = false
  }
}
