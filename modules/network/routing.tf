resource "aws_route_table" "terraform-public-rt" {
  vpc_id = aws_vpc.tf-modules.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.default.id
  }

  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
}

resource "aws_route_table" "terraform-private-rt" {
  vpc_id = aws_vpc.tf-modules.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = var.natgw_id
  }

  tags = {
    Name = "${var.vpc_name}-private-rt"
  }
}

resource "aws_route_table_association" "terraform-public-rta" {
  count          = length(aws_subnet.Public-Subnet[*].id)
  subnet_id      = element(aws_subnet.Public-Subnet[*].id, count.index)
  route_table_id = aws_route_table.terraform-public-rt.id
}

resource "aws_route_table_association" "terraform-private-rta" {
  count          = length(aws_subnet.Private-Subnet[*].id)
  subnet_id      = element(aws_subnet.Private-Subnet[*].id, count.index)
  route_table_id = aws_route_table.terraform-private-rt.id
}
