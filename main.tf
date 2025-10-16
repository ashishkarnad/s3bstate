resource "aws_s3_bucket" "tfstatebck" {
    bucket = "tfstatebckend14jan"
    server_side_encryption_configuration {
        rule {
            apply_server_side_encryption_by_default {
            sse_algorithm     = "AES256"
            }
            
            }
        }
    versioning {
        enabled = true
    }
    acl   = "private"

    tags = {
        Name = "tfstatebackend",
        environment = "Prod"


    }
}

#dynamodb table
resource "aws_dynamodb_table" "tfstate_lock" {
    name = "tfstate_lock"
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "LockID"
    attribute {
      name = "LockID"
      type = "S"
    }
}