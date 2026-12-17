resource "aws_instance" "web_ec2" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  key_name                    = aws_key_pair.deployer_key.key_name
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  user_data                   = file("${path.module}/user_data/web.sh")
  user_data_replace_on_change = true

  tags = {
    Name = "04-web-ec2"
  }
}
