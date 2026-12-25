resource "aws_s3_bucket" "wordpress_bucket" {
  bucket = "nautilus-s3-649203999-t4q4"
}

resource "aws_s3_bucket_acl" "wordpress_bucket_acl" {
  bucket = aws_s3_bucket.wordpress_bucket.id
  acl    = "private"
}