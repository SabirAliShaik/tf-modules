resource "aws_subnet" "Private-Subnet" {
  count             = length(var.private_subnet_cidr)
  vpc_id            = aws_vpc.tf-modules.id
  cidr_block        = element(var.private_subnet_cidr, count.index)
  availability_zone = element(var.azs, count.index)

  tags = {
    Name = "${var.vpc_name}-private-subnet-${count.index + 1}"
  }
}
