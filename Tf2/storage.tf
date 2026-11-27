# Create S3 Bucket
resource "aws_s3_bucket" "s3_bucket" {
  bucket = var.bucket_name
}

# Enable S3 Bucket Versioning
resource "aws_s3_bucket_versioning" "s3_versioning" {
  bucket = aws_s3_bucket.s3_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
