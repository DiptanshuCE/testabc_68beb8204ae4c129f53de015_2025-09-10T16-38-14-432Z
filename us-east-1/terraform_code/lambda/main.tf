terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 3.0"
        }
    }
}

provider "aws" {
    region = "us-east-1"
}

resource "aws_lambda_permission" "LambdaPermission" {
    action = "lambda:InvokeFunction"
    function_name = "${aws_lambda_function.LambdaFunction.arn}"
    principal = "apigateway.amazonaws.com"
    source_arn = "arn:aws:execute-api:us-east-1:529928147507:2lwua6ryu9/*/*"
}

resource "aws_lambda_function" "LambdaFunction" {
    description = ""
    environment {
        variables {
            S3_BUCKET = "infrasync"
            NODE_OPTIONS = "--enable-source-maps"
            NODE_ENV = "production"
        }
    }
    function_name = "former2-scan-dev-scan"
    handler = "handler.scan"
    architectures = [
        "x86_64"
    ]
    s3_bucket = "prod-04-2014-tasks"
    s3_key = "/snapshots/529928147507/former2-scan-dev-scan-f4a4401d-2300-4fea-91fa-f74aa6a4302b"
    s3_object_version = "2RrxfuCZskCqOr2vqUcbfkUMNtIgVo2X"
    memory_size = 1024
    role = "arn:aws:iam::529928147507:role/former2-scan-dev-us-east-1-lambdaRole"
    runtime = "nodejs18.x"
    timeout = 300
    tracing_config {
        mode = "PassThrough"
    }
    tags = {
        STAGE = "dev"
    }
}
