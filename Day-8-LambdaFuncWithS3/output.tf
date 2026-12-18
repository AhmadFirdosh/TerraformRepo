output "s3_bucket_name" {
  value = aws_s3_bucket.upload_bucket.bucket
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.upload_bucket.arn
}

output "lambda_function_arn" {
  value = aws_lambda_function.s3_lambda.arn
}

output "scheduler_arn" {
  value = aws_scheduler_schedule.s3_scheduler.arn
}

output "lambda_role_arn" {
  value = aws_iam_role.lambda_role.arn
}

output "scheduler_role_arn" {
  value = aws_iam_role.scheduler_role.arn
}
