resource "aws_nat_gateway" "ngw" {
    allocation_id= aws_eip.example.id
    subnet_id = aws_subnet.public-subnet-b.id
    tags={
        Name="my_nat_gateway"
    }
  
}
