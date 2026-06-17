variable "environment" {
  default = "prod"
  type = string
}

variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
  description = "RHEL9 joindeveops image"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type should be either t3.micro or t3.small."
  }
}

variable "ec2_tags" {
  type = map(string)
  default = {
    Name        = "demo_variables"
    Project     = "roboshop"
    Environment = "Dev"
  }

}

variable "sg_name" {
  type    = string
  default = "allow_terrform"
}

variable "port" {
  type    = number
  default = 0
}

variable "cidr" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "sg_tags" {
  type = map(string)
  default = {
    Name        = "allow_terraform"
    Project     = "roboshop"
    Environment = "Dev"
  }
}