# -----------------------------------------------------------------------
# aws_s3_bucket — core bucket resource
# -----------------------------------------------------------------------
resource "aws_s3_bucket" "this" {
  bucket        = var.bucket_name
  force_destroy = false
}

# -----------------------------------------------------------------------
# aws_s3_bucket_versioning
# Status "Disabled" — versioning was never enabled on this bucket.
# -----------------------------------------------------------------------
resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = "Disabled"
  }
}

# -----------------------------------------------------------------------
# aws_s3_bucket_server_side_encryption_configuration
# AES256 (SSE-S3) with bucket key enabled; SSE-C blocked.
# -----------------------------------------------------------------------
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
    bucket_key_enabled = true
  }
}

# -----------------------------------------------------------------------
# aws_s3_bucket_public_access_block
# All four public-access block settings are enabled.
# -----------------------------------------------------------------------
resource "aws_s3_bucket_public_access_block" "this" {
  bucket = aws_s3_bucket.this.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
