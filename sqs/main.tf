resource "aws_sqs_queue" "queue" {
  name = "job-queue"
}

output "queue_url" {
  value = aws_sqs_queue.queue.id
}
