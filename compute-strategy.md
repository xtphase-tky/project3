# Compute Strategy

## Overview

This system uses a hybrid compute approach to optimize cost and performance.

---

## Compute Models

### 1. AWS Lambda

Used for:
- API handling
- Lightweight transformations
- Event triggers

Characteristics:
- Serverless
- Instant scaling
- Pay-per-request

---

### 2. ECS Fargate

Used for:
- Heavy computation
- Long-running jobs
- Batch processing

Characteristics:
- Container-based
- No infrastructure management
- Scales with demand

---

### 3. SQS (Buffer Layer)

Used for:
- Job queuing
- Load smoothing
- Decoupling services

---

## Decision Logic

| Scenario | Compute Choice |
|----------|--------------|
| Quick API response | Lambda |
| CPU-heavy task | ECS Fargate |
| Async workload | SQS + ECS |

---

## Benefits

- Cost optimization
- Scalability per workload type
- Better fault isolation
- Reduced system coupling
