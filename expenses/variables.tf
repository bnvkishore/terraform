variable "project" {
  default = "expenses"
  type    = string
}

variable "environment" {
  default = "dev"
  type    = string
}

variable "ami_id" {
  default = "ami-0220d79f3f480ecf5"
  type    = string
}

variable "instances" {
  type = map(any)
  default = {
    db = {
      instance_type = "t3.small"
    },
    backend = {
      instance_type = "t3.micro"
    },
    frontend = {
      instance_type = "t3.micro"
    }
  }
}

variable "common_tags" {
  default = {
    Project     = "expenses"
    Environment = "dev"
  }
}

variable "port" {
  default = 0
  type    = number
}

variable "cidr" {
  default = ["0.0.0.0/0"]
  type    = list(string)
}

variable "domain_name" {
  default = "daws90.shop"
  type    = string
}

variable "zone_id" {
  default = "Z04294741VQNEFJ1F5FHE"
  type    = string
}
