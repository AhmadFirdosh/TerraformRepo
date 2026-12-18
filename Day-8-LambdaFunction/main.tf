### Creation of Lambda function ###
resource "aws_lambda_function" "my_lambda" {
  function_name = "ahmad_lambda"
  role          = aws_iam_role.iam_for_mylambda.arn    #role attached to lambda
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.9"
  filename = "lambda_function.zip"
  source_code_hash = filebase64sha256("lambda_function.zip")
}

### Creation of roles ###
resource "aws_iam_role" "iam_for_mylambda" {
    name = "Ahmad-Lambda-Execution-Role"
    assume_role_policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "sts:AssumeRole"
            ],
            "Principal": {
                "Service": [
                    "lambda.amazonaws.com"
                ]
            }
        }
    ]
    })
}

### creation of policy for lambda and attaching it to the role ###
resource "aws_iam_role_policy" "policy_for_lambda" {
  name = "policy_for_lambda"
  role = aws_iam_role.iam_for_mylambda.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "events:InvokeFunction"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

###### Event bridge IAM role #######
resource "aws_iam_role" "ahmad_scheduler_role" {
  name = "eventbridge-scheduler-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "scheduler.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

###### IAM policy for EventBridge scheduler role ###
resource "aws_iam_role_policy" "scheduler_policy" {
  name = "scheduler_policy"
  role = aws_iam_role.ahmad_scheduler_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "lambda:InvokeFunction"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

###Scheduler job to invoke lambda function every 5 minutes ###
resource "aws_scheduler_schedule" "job" {
  name = "ahmad-scheduler-job"
  description = "This is a scheduler job to invoke lambda function"
  schedule_expression = "cron(0 9 * * ? *)"
  flexible_time_window { mode = "OFF" }
  target { 
    arn = aws_lambda_function.my_lambda.arn
      role_arn = aws_iam_role.ahmad_scheduler_role.arn 
      }
}