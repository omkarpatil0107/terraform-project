# Key pair 

resource "aws_key_pair" "deployer" {
    key_name = "tws-terraform-key"
    public_key = file("/mnt/d/terraform-project/terra-key.pub")

}

#Defult vpc

resource "aws_default_vpc" "default" {
  
}

# Security Group

resource "aws_security_group" "twssecurity" {
    name = "allow ports"
    description = "this SG is to open Ports for EC2 instance"
    vpc_id = aws_default_vpc.default.id # interpolation

    # incoming
    ingress {
        description = "this is for SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        
    }

    # outgoing 
    egress {
        description = "This is for outgoing internet"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
 }

}

resource "aws_instance" "my_instance" {
    ami = "ami-02b8269d5e85954ef" #ubuntu
    instance_type = "t2.micro" #free tier
    key_name = aws_key_pair.deployer.key_name #key
    security_groups =[aws_security_group.twssecurity.name] #SG
    tags = {
        Name = "terra-automate" #Name
    }
}