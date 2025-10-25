resource "aws_security_group" "nginx-server-security-group" {
	name = "${var.server_name}-sg"
	description = "Security group allowing SSH and HTTP access"
	
	ingress {
		from_port = 22
		to_port = 22
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}
	
	ingress {
		from_port = 80
		to_port = 80
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}
	
	egress{
		from_port = 0
		to_port = 0
		protocol = "-1"
		cidr_blocks = ["0.0.0.0/0"]
	}

    tags = {
        Name = "${var.server_name}-sg"
        Environment = var.environment
        Owner = "testing@gmail.com"
        Team = "DevOps"
        Project = "Learning terraform"
    }
}