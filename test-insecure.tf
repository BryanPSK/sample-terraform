# Test file with security issues for Dependabot testing

# Insecure S3 bucket - no encryption, public access
resource "aws_s3_bucket" "insecure_test" {
  bucket = "test-insecure-bucket-${var.environment}"
  
  # No encryption configured
  # No versioning
  # No logging
  
  tags = {
    Name = "Insecure Test Bucket"
  }
}

# Security group with overly permissive rules
resource "aws_security_group" "insecure_sg" {
  name        = "insecure-sg"
  description = "Insecure security group for testing"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Open to the world!
  }

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # RDP open to the world!
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# IAM policy with overly broad permissions
resource "aws_iam_policy" "insecure_policy" {
  name        = "insecure-policy"
  description = "Overly permissive IAM policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "*"  # All actions allowed!
        Resource = "*"  # On all resources!
      }
    ]
  })
}
