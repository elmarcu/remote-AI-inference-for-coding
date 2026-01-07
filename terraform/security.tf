resource "aws_security_group" "llm" {
  name   = "${var.project_name}-sg"
  vpc_id = aws_vpc.llm.id

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["10.100.0.0/22"] # Client VPN range
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.100.0.0/22"] # Allow VPN clients to reach HTTPS LLM endpoint
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Project = var.project_name
  }
}
