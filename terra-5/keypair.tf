resource "aws_key_pair" "deployer_key" {
  key_name   = "terra-ec2-key"
  public_key = file("~/.ssh/terra-ec2-key.pub")
}
