# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  vpc_security_group_ids = [
    "sg-e78a2db4d427f74e2"
  ]

  tags = {
    Name = "nautilus-ec2-t1q5"
  }
}