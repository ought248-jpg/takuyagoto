output "alb_dns_name" {
  description = "ALBのアクセス用DNS名"
  value       = "http://${aws_lb.main.dns_name}"
}

output "rds_endpoint" {
  description = "RDSのエンドポイント"
  value       = aws_db_instance.main.endpoint
}

output "ec2_id"       { value = aws_instance.web.id }
output "rds_id"       { value = aws_db_instance.db.identifier }
output "rds_address"  { value = aws_db_instance.db.address }
output "alb_dns_name" { value = aws_lb.alb.dns_name }
output "tg_arn"       { value = aws_lb_target_group.tg.arn }
