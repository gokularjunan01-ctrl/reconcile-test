variable "service_name" { type = string }
variable "container_image" { type = string }
variable "region" { type = string }
variable "public_subnets" { type = list(string) }
variable "alb_sg" { type = string }
variable "cpu" { type = string }
variable "memory" { type = string }

resource "aws_ecs_cluster" "this" { name = "${var.service_name}-cluster" }

resource "aws_ecs_task_definition" "task" {
  family = "${var.service_name}-task"
  network_mode = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu    = var.cpu
  memory = var.memory

  container_definitions = jsonencode([
    {
      name      = var.service_name
      image     = var.container_image
      essential = true
      portMappings = [{ containerPort = 8080, hostPort = 8080, protocol = "tcp" }]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group = "/ecs/${var.service_name}"
          awslogs-region = var.region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
}

resource "aws_lb" "alb" {
  name = "${var.service_name}-alb"
  internal = false
  load_balancer_type = "application"
  subnets = var.public_subnets
  security_groups = [var.alb_sg]
}

resource "aws_lb_target_group" "tg" {
  name = "${var.service_name}-tg"
  port = 8080
  protocol = "HTTP"
  vpc_id = "" # fill from vpc module output
  health_check { path = "/health" healthy_threshold = 2 unhealthy_threshold = 2 interval = 30 }
}

# Listener and service wiring intentionally minimal; fill ACM cert and vpc id when instantiating.
