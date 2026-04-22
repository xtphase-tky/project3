# 📄 `docs/architecture.md`

```md id="smart_arch_doc"
# Architecture Overview

## System Design Philosophy

This architecture is designed around **event-driven, decoupled compute systems**.

Instead of relying on a single compute model, workloads are distributed based on their nature.

---

## High-Level Flow

1. Client sends request via API Gateway  
2. Lambda processes lightweight logic  
3. Lambda pushes heavy jobs to SQS  
4. ECS Fargate consumes jobs from SQS  
5. Results stored in S3 or database  

---

## Components

### 1. API Gateway
- Entry point for all client requests
- Routes traffic to Lambda

---

### 2. Lambda
- Handles lightweight processing
- Stateless execution
- Triggers async workflows

---

### 3. SQS Queue
- Buffers workload
- Decouples Lambda and ECS
- Prevents system overload

---

### 4. ECS Fargate
- Runs containerized workers
- Processes heavy tasks
- Scales automatically

---

### 5. S3 Storage
- Stores output files and results

---

### 6. CloudWatch
- Logs and monitoring for all services

---

## Architecture Type

- Event-driven architecture
- Serverless + container hybrid
- Fully decoupled system design
