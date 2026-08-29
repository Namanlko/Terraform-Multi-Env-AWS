# DynamoDB Table for this environment
resource "aws_dynamodb_table" "my-dynamo" {
  name         = "${var.my-env}-aws-dynamo-db-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}
