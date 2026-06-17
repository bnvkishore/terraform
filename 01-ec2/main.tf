resource "aws_instance" "terraform_demo" {
    # ami_id = "ami-0220d79f3f480ecf5"
    ami = "ami-0220d79f3f480ecf5"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.allow_terraform.id] #list
    tags = {
        Name = "terraform-demo-1"
        Project = "roboshop"
        Environment = "dev"
    }
}

# it created in default vpc
resource "aws_security_group" "allow_terraform" {
    name = "allow_terraform"
    description = "Allow TLS inbound traffic and all outbound traffic"
    
    egress {
        from_port        = 0
        to_port          = 0
        protocol         = "-1" # all traffice
        cidr_blocks      = ["0.0.0.0/0"]
    }

    tags = {
        Name: "allow_terraform"
        Project = "roboshop"
        Environment = "dev"
    }   
}