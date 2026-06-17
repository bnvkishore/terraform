resource "aws_instance" "demo_variables" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_terraform.id] #list
  tags                   = merge(
    var.comnon_tags,
    {
      Name = "terraform-demo"
      Component = "demo"
    }
  )
}

resource "aws_security_group" "allow_terraform" {
  name        = var.sg_name
  description = "All TLS inbound traffic and all outbound traffice"

  egress {
    from_port   = var.port
    to_port     = var.port
    protocol    = "-1" # all traffice
    cidr_blocks = var.cidr
  }

  tags                   = merge(
    var.comnon_tags,
    {
      Name = var.sg_name
      Component = "demo"
    }
  )
}