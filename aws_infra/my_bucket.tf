# AWS S3 Bucket for this environment
resource "aws_s3_bucket" "my-bucket" {
  bucket = "${var.my-env}-terraform-s3-bucket-rstqvwx"

  tags = {
    Name        = "${var.my-env}-terraform-s3-bucket-rstqvwx"
    environment = var.my-env
  }
}
