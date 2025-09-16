data "aws_ami" "amazon_linux" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  owners = ["amazon"] # Amazon
  
}

resource "aws_instance" "public" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  subnet_id     = var.public_subnets_ids[count.index]

  count         = 2

  tags = {
    Name = "${var.project}-public-instance-${count.index + 1}"
  }
  
}

resource "aws_instance" "private" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  subnet_id     = var.private_subnets_ids[count.index]

  count         = 2

  tags = {
    Name = "${var.project}-private-instance-${count.index + 1}"
  }
  
}