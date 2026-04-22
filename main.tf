provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"
}

module "s3" {
  source = "./modules/s3"
}

module "rds" {
  source          = "./modules/rds"
  subnets         = module.vpc.private_subnets
  vpc_id          = module.vpc.vpc_id
}

module "sqs" {
  source = "./modules/sqs"
}

module "lambda" {
  source        = "./modules/lambda"
  queue_url     = module.sqs.queue_url
}

module "ecs" {
  source          = "./modules/ecs"
  subnets         = module.vpc.private_subnets
  vpc_id          = module.vpc.vpc_id
  queue_arn       = module.sqs.queue_arn
}

module "api" {
  source         = "./modules/api"
  lambda_arn     = module.lambda.lambda_arn
}

module "monitoring" {
  source = "./modules/monitoring"
}
