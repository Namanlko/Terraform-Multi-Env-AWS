# AWS S3 Bucket
resource "aws_s3_bucket" "my-bucket" {
    bucket = "${var.my-env}-terraform-s3-bucket-ic814"
    tags = {
        Name = "${var.my-env}-terraform-s3-bucket-ic814"
        environment = var.my-env
    }
}