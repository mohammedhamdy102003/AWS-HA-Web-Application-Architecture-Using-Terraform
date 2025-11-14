resource "aws_subnet" "public-subnet-a" {
    vpc_id = aws_vpc.vpc.id
    cidr_block = "192.168.3.0/24"
    availability_zone = "us-west-2a"
    tags = {
        Name = "public-subnet-a"
    }
  
}
resource "aws_subnet" "public-subnet-b" {
    vpc_id = aws_vpc.vpc.id
    cidr_block = "192.168.4.0/24"
    availability_zone = "us-west-2b"
    tags = {
        Name = "public-subnet-b"
    }
  
}
resource "aws_subnet" "private-subnet-a" {
    vpc_id = aws_vpc.vpc.id
    cidr_block = "192.168.1.0/211"
    availability_zone = "us-west-2a"
    tags = {
        Name = "private-subnet-a"
    }
  
}
resource "aws_subnet" "private-subnet-b "{
vpc_id = aws_vpc.vpc.id
cidr_block = "192.168.2.0/24"
availability_zone = "us-west-2b"
tags = {
    Name = "private-subnet-b"
  }  
}