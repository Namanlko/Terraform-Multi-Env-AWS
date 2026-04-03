# AWS S3 Bucket
resource "aws_s3_bucket" "my-bucket" {
    bucket = "terraform-s3-bucket-ic814"
    tags = {
        Name = "terraform-s3-bucket-ic814"
    }
}