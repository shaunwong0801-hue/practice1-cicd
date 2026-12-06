locals {
  name = "${var.project}-${var.env}"
}

data "archive_file" "app" {

type = "zip"
source_dir = var.source_dir
output_path = "${path.module}/build/eliza-cicd-dev.zip"

}

resource "aws_iam_role" "lambda_role" {
  name = "${local.name}-lambda-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_policy_attachment" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

resource "aws_iam_role_policy" "read_photo" {
  name = "${local.name}-read-photo"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Effect   = "Allow"
        Resource = [
        
          "${var.bucket_arn}/*"
        ]
      }
    ]
  })
}

resource "aws_cloudwatch_log_group" "lambda_log_group" {
  name              = "/aws/lambda/${local.name}"
  retention_in_days = 1
}

resource "aws_lambda_function" "app" {
    function_name = local.name
    role = aws_iam_role.lambda_role.arn
  runtime = "python3.12"
  handler = "app.handler"
  source_code_hash = data.archive_file.app.output_base64sha256
  filename = data.archive_file.app.output_path
  memory_size = 128
    timeout = 10


    environment {
        variables = {
            BUCKET = var.bucket_name
            PHOTO_KEY   = var.photo_key
            ENV_NAME     = var.env
        }
    }

    vpc_config {
        subnet_ids         = var.subnet_ids
        security_group_ids = var.security_group_ids
    }

    depends_on = [
        aws_iam_role_policy_attachment.lambda_policy_attachment,
        aws_cloudwatch_log_group.lambda_log_group
    ]
}

resource "aws_lambda_function_url" "app" {
  function_name      = aws_lambda_function.app.function_name
  authorization_type = "NONE"
}

# Since Oct 2025 a public Function URL needs BOTH permissions below
resource "aws_lambda_permission" "public_url" {
  statement_id           = "AllowPublicFunctionUrl"
  action                 = "lambda:InvokeFunctionUrl"
  function_name          = aws_lambda_function.app.function_name
  principal              = "*"
  function_url_auth_type = "NONE"

  depends_on = [aws_lambda_function_url.app] # avoid a "concurrent update" race
}

resource "aws_lambda_permission" "public_invoke" {
  statement_id             = "AllowPublicInvokeViaUrl"
  action                   = "lambda:InvokeFunction"
  function_name            = aws_lambda_function.app.function_name
  principal                = "*"
  invoked_via_function_url = true # only via the URL, not direct API calls

  depends_on = [aws_lambda_function_url.app]
}