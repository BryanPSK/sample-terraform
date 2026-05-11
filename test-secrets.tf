# THIS IS A TEST FILE TO VERIFY SECURITY SCANNING
# DO NOT USE IN PRODUCTION

provider "aws" {
  region     = "us-east-1"
  access_key = "AKIAIOSFODNN7EXAMPLE"
  secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

# Another example with hardcoded credentials
variable "database_password" {
  default = "SuperSecret123!Password"
}

# API key example
locals {
  api_key = "sk-1234567890abcdefghijklmnopqrstuvwxyz"
}
