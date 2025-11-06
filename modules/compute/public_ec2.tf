resource "aws_instance" "Public-Server" {
  count                       = var.environment == "prod" ? 3 : 1
  ami                         = lookup(var.amis, var.aws_region)
  instance_type               = "t2.micro"
  subnet_id                   = element(var.public_subnets, count.index)
  key_name                    = var.key_name
  vpc_security_group_ids      = [var.sg_id]
  associate_public_ip_address = true
  tags = {
    Name        = "${var.vpc_name}-Public-Server-${count.index + 1}"
    Environment = var.environment
  }
  user_data = <<-EOF
  	#!/bin/bash
        sudo apt install nginx -y
        sudo systemctl enable nginx
        sudo systemctl start nginx
        echo "<h1>$(cat /etc/hostname)</h1>" >> /var/www/html/index.nginx-debian.html
        echo "<h1>${var.vpc_name}-Public-Server-${count.index + 1}</h1>" >> /var/www/html/index.nginx-debian.html
    EOF
}
