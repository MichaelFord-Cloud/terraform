#s3

resource "aws_s3_bucket" "michael" {
  bucket = "my-tf-bucket"

  tags = {
    Name        = var.my-tf-bucket 
    Environment = "production"
  }
}

#s3 versioning

resource "aws_s3_bucket_versioning" "versioning_michael" {
  enabled = true

   tags = {
    Name        = "versioning-s3"
  }
}
# sse config

resource "aws_kms_key" "mykey" {
  description             = "This key is used to encrypt bucket objects"
  deletion_window_in_days = 5
}

resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
  bucket = aws_s3_bucket.my-tf-bucket.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.mykey.arn
      sse_algorithm     = "aws:kms"
    }
  }
}

# public access

resource "aws_s3_bucket_public_access_block" "michael" {
  bucket = aws_s3_bucket.my-tf-bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

#lifecycle

resource "aws_s3_bucket_lifecycle_configuration" "lc" {
  bucket = aws_s3_bucket.my-tf-bucket.id

  rule {
    id = "rule-1"

    # ... other transition/expiration actions ...

    status = "Enabled"
  }
}
