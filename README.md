# 🚀 Smart Compute Architecture (Lambda + ECS Fargate)

## 📌 Overview

This project demonstrates a modern cloud-native architecture using a hybrid compute model:

- AWS Lambda for lightweight, event-driven workloads
- ECS Fargate for containerized processing
- SQS for asynchronous decoupling
- API Gateway as the entry point

The goal is to optimize compute usage by selecting the right execution model per workload.

---

## ❗ Problem Statement

Traditional architectures rely heavily on EC2, leading to:

- Idle compute costs
- Poor scalability granularity
- Tight coupling of services

---

## ✅ Solution

A hybrid compute system that:
- Uses serverless where possible
- Uses containers for heavy workloads
- Decouples services using messaging queues
- Scales automatically based on demand

---

## 🏗️ Architecture

API Gateway → Lambda → SQS → ECS Fargate → S3 / RDS

> See `/docs/architecture.md` for detailed flow

---

## ⚙️ Tech Stack

- AWS Lambda
- AWS ECS (Fargate)
- API Gateway
- SQS
- S3
- CloudWatch
- Terraform

---

## 🔥 Features

- Serverless API layer
- Event-driven processing pipeline
- Containerized background workers
- Fully decoupled architecture
- Auto-scaling compute model
- No EC2 dependency

---

## ⚡ Compute Strategy

| Workload Type        | Service Used |
|---------------------|-------------|
| API requests        | Lambda      |
| Async jobs          | SQS + ECS   |
| Heavy processing    | ECS Fargate |
| Storage             | S3          |

---

## 📊 Benefits

- Reduced idle cost (no always-on servers)
- Independent scaling per service
- Better fault isolation
- Easier maintenance

---

## 🚀 Deployment

```bash
terraform init
terraform plan
terraform apply
