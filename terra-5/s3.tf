resource "aws_s3_bucket" "webapp-bkt" {
  bucket        = "terra-s3-web-bkt"
  force_destroy = true

  tags = {
    Name = "terra-s3-web-bkt"
  }
}
