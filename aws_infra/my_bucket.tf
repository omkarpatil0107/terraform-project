# s3 Bucket

resource "aws_s3_bucket" "my_bucket" {
    bucket = "${var.my-env}omkar-terraform-bucket-7484"

    tags = {
      Name = "${var.my-env}omkar-demo-bucket"
      environment = var.my-env

    }
}