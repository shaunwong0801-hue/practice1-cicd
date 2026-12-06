data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "photo" {
  bucket = "${var.project}-${var.env}-${data.aws_caller_identity.current.account_id}" # <-- CHANGE to your state bucket name
  

force_destroy = true    
}

resource "aws_s3_bucket_public_access_block" "name" {

    bucket = aws_s3_bucket.photo.id
    
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true  
    restrict_public_buckets = true
  
}