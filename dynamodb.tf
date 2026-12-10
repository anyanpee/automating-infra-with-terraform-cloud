resource "aws_dynamodb_table" "terraform_locks" {
  name         = "pbl-terraform-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "pbl-terraform-locks"
    Environment = var.environment
  }
}
