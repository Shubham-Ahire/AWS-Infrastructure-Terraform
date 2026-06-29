resource "aws_instance" "webserver1" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public1.id
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = file("userdata.sh")

  tags = {
    Name = "WebServer-1"
  }
}

resource "aws_instance" "webserver2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public2.id
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = file("userdata2.sh")

  tags = {
    Name = "WebServer-2"
  }
}