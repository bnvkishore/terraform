resource "aws_route53_record" "expenses" {
  for_each = aws_instance.expenses
  zone_id  = var.zone_id
  name     = "${each.key}-${var.environment}.${var.domain_name}"
  type     = "A"
  ttl      = 1
  records  = [each.value.private_ip]
}

resource "aws_route53_record" "frontend" {
  name    = var.domain_name
  zone_id = var.zone_id
  type    = "A"
  ttl     = 1
  records = [lookup(aws_instance.expenses, "frontend").public_ip]
}