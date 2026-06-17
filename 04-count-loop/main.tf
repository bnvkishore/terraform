resource "aws_instance" "roboshop" {
  count         = length(var.instances)
  ami           = var.ami_id
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"
  vpc_security_group_ids = [
    aws_security_group.roboshop[count.index].id,
    aws_security_group.common.id
  ] #list
  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}" #interpolation
  }
}

resource "aws_security_group" "roboshop" {
  count       = length(var.instances)
  name        = "${var.project}-${var.environment}-${var.instances[count.index]}"
  description = "All TLS inbound traffic and all outbound traffice"

  egress {
    from_port   = var.port
    to_port     = var.port
    protocol    = "-1" # all traffice
    cidr_blocks = var.cidr
  }

  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}" #interpolation
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group" "common" {
  name        = "${var.project}-${var.environment}-common"
  description = "All TLS inbound traffic and all outbound traffice"

  egress {
    from_port   = var.port
    to_port     = var.port
    protocol    = "-1" # all traffice
    cidr_blocks = var.cidr
  }

  tags = {
    Name = "${var.project}-${var.environment}-common" #interpolation
  }

  lifecycle {
    create_before_destroy = true
  }
}