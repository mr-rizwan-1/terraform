resource "aws_instance" "web_ec2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.deployer_key.key_name
  vpc_security_group_ids = [aws_security_group.web-sg.id]
  iam_instance_profile   = "web-ec2-s3-role"
  user_data              = file("${path.module}/user_data/web.sh")

  depends_on = [aws_s3_bucket.webapp-bkt]

  tags = {
    Name = "05-web-ec2"
  }
}
