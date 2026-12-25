resource "aws_s3_bucket" "nautilus_lifecycle" {
  bucket = "nautilus-lifecycle-649203999-t4q1"
}

resource "aws_s3_bucket_versioning" "nautilus_versioning" {
  bucket = aws_s3_bucket.nautilus_lifecycle.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "nautilus_lifecycle" {
  bucket = aws_s3_bucket.nautilus_lifecycle.id

  rule {
    id     = "nautilus-lifecycle-rule-t4q1"
    status = "Enabled"

    filter {}

    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }

    expiration {
      days = 365
    }
  }
}