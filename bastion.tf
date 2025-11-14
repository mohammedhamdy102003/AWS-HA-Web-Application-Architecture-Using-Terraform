resource "aws_instance" "bastion-host" {
    ami="ami-0c5204531f799e0c6"
    instance_type = t2.micro
    key_name="my-key-pair"
    subnet_id=aws_subnet.public-subnet-a.id
    associate_public_ip_address = true
    availability_zone = "us-west-2a"
    tags = {
      Name="bastion-host"
    }
    
  
}