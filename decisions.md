# Design Decisions

## 1. Lambda for API Layer

### Decision:
Use Lambda instead of EC2/API servers

### Reason:
- Reduces idle cost
- Auto scales instantly
- Simplifies API management

---

## 2. ECS Fargate for Heavy Workloads

### Decision:
Use Fargate instead of EC2-based ECS

### Reason:
- No server management
- Fine-grained resource allocation
- Pay-per-use model

---

## 3. SQS for Decoupling

### Decision:
Introduce message queue between services

### Reason:
- Prevents system overload
- Enables async processing
- Improves reliability

---

## 4. API Gateway as Entry Point

### Decision:
Use API Gateway for all requests

### Reason:
- Centralized routing
- Built-in scaling
- Easy Lambda integration

---

## 5. Event-Driven Architecture

### Decision:
Use asynchronous processing model

### Reason:
- Better scalability
- Loose coupling between services
- Resilient system design

---

## Trade-offs

- Increased architectural complexity
- Debugging distributed flows is harder
- More services to manage

---

## Future Enhancements

- Step Functions for orchestration
- EventBridge for event routing
- Authentication layer (Cognito/JWT)
- Observability dashboards
