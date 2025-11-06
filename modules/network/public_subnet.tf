resource "aws_subnet" "Public-Subnet" {
  count             = length(var.public_subnet_cidr)
  vpc_id            = aws_vpc.tf-modules.id
  cidr_block        = element(var.public_subnet_cidr, count.index)
  availability_zone = element(var.azs, count.index)

  tags = {
    Name = "${var.vpc_name}-public-subnet-${count.index + 1}"
  }
}
