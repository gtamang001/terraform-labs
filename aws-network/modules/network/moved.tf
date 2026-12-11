moved {
  from = aws_route_table_association.public
  to   = aws_route_table_association.public["a"]
}