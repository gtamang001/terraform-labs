moved {
  from = aws_subnet.subnet_a
  to   = aws_subnet.lab["a"]
}

moved {
  from = aws_subnet.subnet_b
  to   = aws_subnet.lab["b"]
}

moved {
  from = aws_vpc.lab
  to   = module.network.aws_vpc.lab
}

moved {
  from = aws_subnet.lab
  to   = module.network.aws_subnet.lab
}

moved {
  from = aws_internet_gateway.lab
  to   = module.network.aws_internet_gateway.lab
}

moved {
  from = aws_route_table.public
  to   = module.network.aws_route_table.public
}

moved {
  from = aws_route.internet
  to   = module.network.aws_route.internet
}

moved {
  from = aws_route_table_association.public
  to   = module.network.aws_route_table_association.public
}