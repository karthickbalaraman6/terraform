# --------------------
#  PROVIDER CONFIG
# --------------------
provider "aws" {
  region = var.aws_region
}

# --------------------
#  VPC
# --------------------
resource "aws_vpc" "myvpc" {
  cidr_block           = var.vpc_cidr

  tags = {
    Name = "terraform-vpc"
  }
}

# --------------------
#  SUBNET
# --------------------
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.subnet_cidr

  tags = {
    Name = "terraform-public-subnet"
  }
}


# --------------------
#  INTERNET GATEWAY
# --------------------
resource "aws_internet_gateway" "myigw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "terraform-igw"
  }
}


# --------------------
#  ROUTE TABLE
# --------------------
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }

  tags = {
    Name = "terraform-public-rt"
  }
}

# --------------------
#  ROUTE TABLE ASSOCIATION
# --------------------
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}


# --------------------
#  SECURITY GROUP
# --------------------
resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_vpc.myvpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_ssh"
  }
}

# --------------------
#  EC2 INSTANCE
# --------------------
resource "aws_instance" "my_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_subnet.id
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]

  tags = {
    Name = "terraform-ec2"
  }
}

