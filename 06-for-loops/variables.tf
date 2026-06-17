variable "environment" {
  default = "dev"
  type    = string
}

variable "project" {
  default = "roboshop"
  type    = string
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

variable "instances" {
  # default = ["mongodb", "redis", "mysql", "rabbitmq", "catalogue", "user", "cart", "shipping", "payment", "frontend"]
  type    = map
  default = {
    mongodb = {
      "instance_type": "t3.micro"
    },
    redis = {
      "instance_type": "t3.micro"
    },
    mysql = {
      "instance_type": "t3.micro"
    },
    rabbitmq = {
      "instance_type": "t3.micro"
    },
    catalogue = {
      "instance_type": "t3.micro"
    },
    user = {
      "instance_type": "t3.micro"
    },
    cart = {
      "instance_type": "t3.micro"
    },
    shipping = {
      "instance_type": "t3.micro"
    },
    payment = {
      "instance_type": "t3.micro"
    },
    frontend = {
      "instance_type": "t3.micro"
    },
  }
}

variable "zone_id" {
  default = "Z04294741VQNEFJ1F5FHE"
  type    = string
}

variable "domain_name" {
  default = "daws90.shop"
  type    = string
}