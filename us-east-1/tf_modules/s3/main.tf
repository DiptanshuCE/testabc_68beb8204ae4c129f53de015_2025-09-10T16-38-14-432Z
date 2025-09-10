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

resource "aws_s3_bucket" "S3Bucket" {
    bucket = "serverless-framework-deployments-us-east-1-1e0b675d-952d"
}

resource "aws_s3_bucket" "S3Bucket2" {
    bucket = "infrasync"
}

resource "aws_s3_bucket" "S3Bucket3" {
    bucket = "terraformer-test-api-dev-serverlessdeploymentbucke-pwxd2irfmgmi"
}

resource "aws_s3_bucket_policy" "S3BucketPolicy" {
    bucket = "${aws_s3_bucket.S3Bucket3.id}"
    policy = "{\"Version\":\"2008-10-17\",\"Statement\":[{\"Effect\":\"Deny\",\"Principal\":\"*\",\"Action\":\"s3:*\",\"Resource\":[\"arn:aws:s3:::terraformer-test-api-dev-serverlessdeploymentbucke-pwxd2irfmgmi/*\",\"arn:aws:s3:::terraformer-test-api-dev-serverlessdeploymentbucke-pwxd2irfmgmi\"],\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}}}]}"
}
