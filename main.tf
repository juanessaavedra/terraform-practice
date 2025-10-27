terraform {
	backend "s3" {
		bucket = "tfstate-terraform-practice" #Nombre bucket creado manualmente desde AWS
		key = "state/terraform.tfstate" #En donde se va guardar en el bucket
		region = "us-east-1"
	}
}

module "nginx_server_dev" {
	source = "./nginx_server_module"
	
	ami_id = "ami-0440d3b780d96b29d"
	instance_type = "t3.medium"
	server_name = "nginx-server"
	environment = "dev"
}

module "nginx_server_qa" {
	source = "./nginx_server_module"
	
	ami_id = "ami-0440d3b780d96b29d"
	instance_type = "t3.medium"
	server_name = "nginx-server"
	environment = "qa"
}

output "nginx_dev_ip" {
	description = "Direccion IP publica de la instancia EC2"
	value = module.nginx_server_dev.server_public_ip
}

output "nginx_dev_dns" {
	description = "DNS publico de la instancia EC2"
	value = module.nginx_server_dev.server_public_dns
}

output "nginx_qa_ip" {
	description = "Direccion IP publica de la instancia EC2"
	value = module.nginx_server_qa.server_public_ip
}

output "nginx_qa_dns" {
	description = "DNS publico de la instancia EC2"
	value = module.nginx_server_qa.server_public_dns
}