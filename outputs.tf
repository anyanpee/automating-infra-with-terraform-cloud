output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "ext_alb_dns_name" {
  value = module.alb.ext_alb_dns_name
}

output "int_alb_dns_name" {
  value = module.alb.int_alb_dns_name
}

output "rds_endpoint" {
  value     = module.rds.rds_endpoint
  sensitive = true
}

output "efs_dns_name" {
  value = module.efs.efs_dns_name
}
