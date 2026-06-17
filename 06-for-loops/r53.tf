resource "aws_route53_record" "roboshop" {
  for_each = aws_instance.roboshop
  zone_id = var.zone_id
  name    = "${each.key}-${var.environment}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [each.value.private_ip]
  #   records = var.instances[count.index] != "frontend" ? [aws_instance.roboshop[count.index].private_ip] : [aws_instance.roboshop[count.index].public_ip]
}

resource "aws_route53_record" "frontend" {
  count = contains(keys(var.instances), "frontend") ? 1: 0
  zone_id = var.zone_id
  name    = "${var.project}-${var.environment}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [lookup(aws_instance.roboshop, "frontend").public_ip]
}