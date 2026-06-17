resource "aws_instance" "expenses" {
  for_each               = var.instances
  ami                    = var.ami_id
  instance_type          = each.value.instance_type
  vpc_security_group_ids = []
}

resource "aws_security_group" "expenses" {
  for_each    = var.instances
  name        = "${var.project}-${var.environment}-${each.key}"
  description = "All TLS inbound traffic and all outbound traffic"
  egress {
    from_port   = var.port
    to_port     = var.port
    protocol    = "-1" # allow all traffice
    cidr_blocks = var.cidr
  }
  tags = merge(
    var.common_tags,
    {
      Name = "${var.project}-${var.environment}-${each.key}"
    }
  )
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group" "common" {
  name        = "${var.project}-${var.environment}-common"
  description = "All TLS inbound traffic and all outbound traffic"
  egress {
    from_port   = var.port
    to_port     = var.port
    protocol    = "-1" # allow all traffice
    cidr_blocks = var.cidr
  }
  tags = merge(
    var.common_tags,
    {
      Name = "${var.project}-${var.environment}-common"
    }
  )
  lifecycle {
    create_before_destroy = true
  }
}
