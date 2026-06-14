data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "web_server" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  subnet_id = var.subnet_id

  vpc_security_group_ids = [
    var.security_group_id
  ]
  iam_instance_profile = var.iam_instance_profile

  user_data = <<-EOF
#!/bin/bash
dnf update -y
dnf install httpd -y

systemctl start httpd
systemctl enable httpd

echo "<h1>Terraform DevOps Project</h1>" > /var/www/html/index.html
EOF

  tags = {
    Name = "terraform-web-server"
  }
}
