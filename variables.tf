# AWS region
variable "aws_region" {
  description = "AWS region where resources will be created"
  default     = "ap-south-1"
}

# vpc_cidr
variable "vpc_cidr" {
  description = "AWS region where resources will be created"
  default     = "10.0.0.0/16"
}

#public_subnet
variable "subnet_cidr"{
    description = "public subent for myvpc"
    default = "10.0.1.0/24"
}

#ami
variable "ami_id"{
    description = "ami id for ec2"
    default = 
}

#instance type
variable "instance_type"{
    description = "instance type"
    default ="t2.micro"
}

#keypair
variable "key_name"{
    default = "realubuntu"
}


