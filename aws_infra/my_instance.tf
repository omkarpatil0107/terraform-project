# EC2 instance
resource "aws_instance" "my_instance" {
    count = var.instance_count
    ami =  var.ami_id
    instance_type = var.instance_type #free-tier
    tags = {
        Name = "${var.my-env}omkar-terraform-instance" #Name

    }
}