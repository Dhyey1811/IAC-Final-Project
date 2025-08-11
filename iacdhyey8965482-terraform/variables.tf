variable "project_prefix" {
  default = "iacdhyey8965482"
}

variable "region" {
  default = "us-east-1"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "availability_zones" {
  default = ["us-east-1a", "us-east-1b"]
}

variable "ami_id" {
  default = "ami-0c101f26f147fa7fd"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "key_name" {
  description = "EC2 Key Pair name"
}

variable "db_username" {
  description = "RDS Username"
}

variable "db_password" {
  description = "RDS Password"
  sensitive   = true
}

variable "db_name" {
  description = "RDS DB Name"
}
