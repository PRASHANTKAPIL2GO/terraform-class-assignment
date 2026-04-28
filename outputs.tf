output "alb_dns_name" {
  value = module.MyALB.alb_dns_name
}

output "vpc_id" {
  value = module.MyVPC.vpc_id
}

output "PublicSubnetIDs" {
  value = [module.MyVPC.public_subnet_1_id, module.MyVPC.public_subnet_2_id]
}
output "PrivateSubnetIDs" {
  value = [module.MyVPC.private_subnet_1_id, module.MyVPC.private_subnet_2_id]
}