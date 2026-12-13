#vpc

resource "aws_vpc" "michael" {
  cidr_block = var.cidr_block
}

#subnet.terraform 

resource "aws_subnet" "subnet_1" {
  vpc_id     = aws_vpc.michael.id
  subnet_cidr_block = var.subnet_cidr_block
  availability_zone = "us-east-1a"

  map_public_ip_on_launch = true

  tags = {
    Name = "Main"
  }
}

#internet gateway
resource "aws_internet_gateway" "internet_gw" {
  vpc_id = aws_vpc.michael.id

  tags = {
    Name = "michael"
  }
}

#route table


resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.rt.id

  route {
    rt_cidr_block = var.route_table_cidr_block
    gateway_id = aws_internet_gateway.internet_gw.id
  }
}

#security group

resource "aws_vpc_security_group_egress_rule" "sg" {
  security_group_id = aws_security_group.sg.id

  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = tcp
  to_port           = 80
}


#ec2

resource "aws_instance" "ec2" {
  ami           = "ami-123"
  instance_type = "t1.large"
  securit_group =  aws_vpc_security_group_egress_rule.sg.id

  tags = {
    Name = "ec2-hey"
  }
}

