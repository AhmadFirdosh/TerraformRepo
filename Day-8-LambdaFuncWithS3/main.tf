## BUCKET creation ##
resource "aws_s3_bucket" "upload_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "Ahmad-Scheduled-Upload"
  }
}

resource "aws_s3_bucket_public_access_block" "upload_bucket" {
  bucket = aws_s3_bucket.upload_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

## LAMBDA ROLE  for S3 ##
resource "aws_iam_role" "lambda_role" {
  name = "Ahmad-S3-Lambda-Role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "lambda.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

## LAMBDA IAM POLICY for S3 ##
resource "aws_iam_role_policy" "lambda_policy" {
  name = "Ahmad-S3-Upload-Policy"
  role = aws_iam_role.lambda_role.id
  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:PutObject"
        ]

        Resource = "${aws_s3_bucket.upload_bucket.arn}/*"
      },
      {
        Effect = "Allow"

        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]

        Resource = "arn:aws:logs:*:*:*"
      }
    ]
  })
}

## PACKAGE LAMBDA CODE ##
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda_code/lambda_function.py"
  output_path = "${path.module}/lambda_function.zip"
}

## LAMBDA FUNCTION for S3 Upload ##
resource "aws_lambda_function" "s3_lambda" {
  function_name = var.lambda_name
  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  role    = aws_iam_role.lambda_role.arn
  handler = "lambda_function.lambda_handler"
  runtime = "python3.9"
  environment {
    variables = {
      BUCKET_NAME = aws_s3_bucket.upload_bucket.bucket
    }
  }

  depends_on = [
    aws_iam_role_policy.lambda_policy
  ]
}

## EVENTBRIDGE SCHEDULER ROLE ##
resource "aws_iam_role" "scheduler_role" {
  name = "Ahmad-S3-Scheduler-Role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "scheduler.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

## POLICY FOR SCHEDULER ROLE ##
resource "aws_iam_role_policy" "scheduler_policy" {
  name = "Ahmad-Scheduler-Invoke-Lambda"
  role = aws_iam_role.scheduler_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"

      Action = [
        "lambda:InvokeFunction"
      ]

      Resource = aws_lambda_function.s3_lambda.arn
    }]
  })
}
##. EVENTBRIDGE SCHEDULER ##
resource "aws_scheduler_schedule" "s3_scheduler" {
  name        = var.scheduler_name
  description = "Scheduled S3 object upload using Lambda"
  schedule_expression = "cron(30 17 18 12 ? 2026)"
  schedule_expression_timezone = "Asia/Kolkata"
  flexible_time_window {
    mode = "OFF"
  }

  target {
    arn      = aws_lambda_function.s3_lambda.arn
    role_arn = aws_iam_role.scheduler_role.arn

    input = jsonencode({
      message = "Scheduled S3 upload"
      file    = "scheduled-file.txt"
    })
  }

  depends_on = [
    aws_iam_role_policy.scheduler_policy
  ]
}
