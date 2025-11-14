resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.vpc.id
    tags = {
        Name = "my_igw"
    }
  
}
resource "aws_route_table" "publicRt" {
    vpc_id=aws_vpc.vpc.id
    route = {
        gateway_id= aws_internet_gateway.igw.id
        cidr_block="0.0.0.0/0"

    }
    tags = {
        Name="public-route-table"
    }
}
resource "aws_route" "PrivartRt" {
    route_table_id= aws_route_table.Private.id
    nat_gateway_id= aws_nat_gateway.ngw.id
    destination_cidr_block="0.0.0.0/0"
  
}
resource "aws_route_table" "Private" {
  vpc_id = aws_vpc.vpc.id
}
resource "aws_route_table_association" "Private1" {
    subnet_id = aws_subnet.private-subnet-a.id
    route_table_id = aws_route_table.Private.id
}
resource "aws_route_table_association" "Private2" {
    subnet_id = aws_subnet.private-subnet-b.id
    route_table_id = aws_route_table.Private.id
}
resource "aws_route_table_association" "Public1" {
    subnet_id = aws_subnet.public-subnet-a.id
    route_table_id = aws_route_table.publicRt.id
}
resource "aws_route_table_association" "Public2" {
    subnet_id = aws_subnet.public-subnet-b.id
    route_table_id = aws_route_table.publicRt.id
}