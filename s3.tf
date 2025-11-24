# Resource block
resource "aws_s3_bucket" "my_bucket" {
    #args
    bucket = "omkar-terraform-bucket-7484"

    tags = {
      Name = "omkar-demo-bucket"

    }
}