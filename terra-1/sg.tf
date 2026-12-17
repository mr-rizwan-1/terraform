resource "aws_security_group" "web" {
  name        = "t1-web-sg"
  description = "t1-web-server"
  vpc_id      = data.aws_vpc.default.id
  tags        = { Name = "t1-web-sg" }
}
