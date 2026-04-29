prashant@prashant-INVALID:~/Documents/terraform-project$ terraform apply
module.MyVPC.aws_eip.nat: Refreshing state... [id=eipalloc-079febc7818b9afc8]
module.MyVPC.aws_vpc.main_vpc: Refreshing state... [id=vpc-0b179596c862f9a05]
module.MyVPC.aws_internet_gateway.main_igw: Refreshing state... [id=igw-0d0b31db3693911ec]
module.MyVPC.aws_subnet.public_subnet_2: Refreshing state... [id=subnet-027f3dd27bf339e96]
module.MyVPC.aws_subnet.public_subnet_1: Refreshing state... [id=subnet-045033f7b315cd2e1]
module.MyVPC.aws_subnet.private_subnet_1: Refreshing state... [id=subnet-05c7ba45674f5c312]
module.MyVPC.aws_subnet.private_subnet_2: Refreshing state... [id=subnet-0c4f0287287d6720e]
module.MyEC2.aws_security_group.ec2_sg: Refreshing state... [id=sg-098d74bbeee626f28]
module.MyALB.aws_security_group.alb: Refreshing state... [id=sg-051b5612fe77d8884]
module.MyVPC.aws_route_table.public_rt: Refreshing state... [id=rtb-0778d63bbbf4dfb28]
module.MyVPC.aws_nat_gateway.main: Refreshing state... [id=nat-0fcb950e7e455671c]
module.MyVPC.aws_route_table_association.public_subnet_2: Refreshing state... [id=rtbassoc-0e0f785a1ac9ade59]
module.MyVPC.aws_route_table_association.public_subnet_1: Refreshing state... [id=rtbassoc-0c8d050328adf1611]
module.MyVPC.aws_route_table.private_rt: Refreshing state... [id=rtb-007a6fe60aedcc3c0]
module.MyALB.aws_vpc_security_group_egress_rule.alb_allow_all_ipv4: Refreshing state... [id=sgr-092fd38ac5a2bdbd1]
module.MyALB.aws_vpc_security_group_ingress_rule.alb_allow_http_ipv4: Refreshing state... [id=sgr-049cbcdcebf600580]
module.MyVPC.aws_route_table_association.private_subnet_2: Refreshing state... [id=rtbassoc-0117c4b104cbbe707]
module.MyVPC.aws_route_table_association.private_subnet_1: Refreshing state... [id=rtbassoc-04e8b294c2e3e5c84]

Terraform used the selected providers to generate the following
execution plan. Resource actions are indicated with the following
symbols:
  + create

Terraform will perform the following actions:

  # module.MyALB.aws_lb.main will be created
  + resource "aws_lb" "main" {
      + arn                                                          = (known after apply)
      + arn_suffix                                                   = (known after apply)
      + client_keep_alive                                            = 3600
      + desync_mitigation_mode                                       = "defensive"
      + dns_name                                                     = (known after apply)
      + drop_invalid_header_fields                                   = false
      + enable_deletion_protection                                   = false
      + enable_http2                                                 = true
      + enable_tls_version_and_cipher_suite_headers                  = false
      + enable_waf_fail_open                                         = false
      + enable_xff_client_port                                       = false
      + enable_zonal_shift                                           = false
      + enforce_security_group_inbound_rules_on_private_link_traffic = (known after apply)
      + id                                                           = (known after apply)
      + idle_timeout                                                 = 60
      + internal                                                     = false
      + ip_address_type                                              = (known after apply)
      + load_balancer_type                                           = "application"
      + name                                                         = "main-alb"
      + name_prefix                                                  = (known after apply)
      + preserve_host_header                                         = false
      + region                                                       = "us-east-1"
      + secondary_ips_auto_assigned_per_subnet                       = (known after apply)
      + security_groups                                              = [
          + "sg-051b5612fe77d8884",
        ]
      + subnets                                                      = [
          + "subnet-027f3dd27bf339e96",
          + "subnet-045033f7b315cd2e1",
        ]
      + tags                                                         = {
          + "Environment" = "production"
          + "Name"        = "main-alb"
        }
      + tags_all                                                     = {
          + "Environment" = "production"
          + "Name"        = "main-alb"
        }
      + vpc_id                                                       = (known after apply)
      + xff_header_processing_mode                                   = "append"
      + zone_id                                                      = (known after apply)

      + access_logs {
          + enabled = false
            # (1 unchanged attribute hidden)
        }

      + subnet_mapping (known after apply)
    }

  # module.MyALB.aws_lb_listener.http will be created
  + resource "aws_lb_listener" "http" {
      + arn                                                                   = (known after apply)
      + id                                                                    = (known after apply)
      + load_balancer_arn                                                     = (known after apply)
      + port                                                                  = 80
      + protocol                                                              = "HTTP"
      + region                                                                = "us-east-1"
      + routing_http_request_x_amzn_mtls_clientcert_header_name               = (known after apply)
      + routing_http_request_x_amzn_mtls_clientcert_issuer_header_name        = (known after apply)
      + routing_http_request_x_amzn_mtls_clientcert_leaf_header_name          = (known after apply)
      + routing_http_request_x_amzn_mtls_clientcert_serial_number_header_name = (known after apply)
      + routing_http_request_x_amzn_mtls_clientcert_subject_header_name       = (known after apply)
      + routing_http_request_x_amzn_mtls_clientcert_validity_header_name      = (known after apply)
      + routing_http_request_x_amzn_tls_cipher_suite_header_name              = (known after apply)
      + routing_http_request_x_amzn_tls_version_header_name                   = (known after apply)
      + routing_http_response_access_control_allow_credentials_header_value   = (known after apply)
      + routing_http_response_access_control_allow_headers_header_value       = (known after apply)
      + routing_http_response_access_control_allow_methods_header_value       = (known after apply)
      + routing_http_response_access_control_allow_origin_header_value        = (known after apply)
      + routing_http_response_access_control_expose_headers_header_value      = (known after apply)
      + routing_http_response_access_control_max_age_header_value             = (known after apply)
      + routing_http_response_content_security_policy_header_value            = (known after apply)
      + routing_http_response_server_enabled                                  = (known after apply)
      + routing_http_response_strict_transport_security_header_value          = (known after apply)
      + routing_http_response_x_content_type_options_header_value             = (known after apply)
      + routing_http_response_x_frame_options_header_value                    = (known after apply)
      + ssl_policy                                                            = (known after apply)
      + tags_all                                                              = (known after apply)
      + tcp_idle_timeout_seconds                                              = (known after apply)

      + default_action {
          + order            = (known after apply)
          + target_group_arn = (known after apply)
          + type             = "forward"
        }

      + mutual_authentication (known after apply)
    }

  # module.MyALB.aws_lb_target_group.main will be created
  + resource "aws_lb_target_group" "main" {
      + arn                                = (known after apply)
      + arn_suffix                         = (known after apply)
      + connection_termination             = (known after apply)
      + deregistration_delay               = "300"
      + id                                 = (known after apply)
      + ip_address_type                    = (known after apply)
      + lambda_multi_value_headers_enabled = false
      + load_balancer_arns                 = (known after apply)
      + load_balancing_algorithm_type      = (known after apply)
      + load_balancing_anomaly_mitigation  = (known after apply)
      + load_balancing_cross_zone_enabled  = (known after apply)
      + name                               = "main-alb-tg"
      + name_prefix                        = (known after apply)
      + port                               = 80
      + preserve_client_ip                 = (known after apply)
      + protocol                           = "HTTP"
      + protocol_version                   = (known after apply)
      + proxy_protocol_v2                  = false
      + region                             = "us-east-1"
      + slow_start                         = 0
      + tags                               = {
          + "Environment" = "production"
          + "Name"        = "main-alb-tg"
        }
      + tags_all                           = {
          + "Environment" = "production"
          + "Name"        = "main-alb-tg"
        }
      + target_type                        = "instance"
      + vpc_id                             = "vpc-0b179596c862f9a05"

      + health_check {
          + enabled             = true
          + healthy_threshold   = 3
          + interval            = 30
          + matcher             = "200"
          + path                = "/"
          + port                = "traffic-port"
          + protocol            = "HTTP"
          + timeout             = 5
          + unhealthy_threshold = 3
        }

      + stickiness (known after apply)

      + target_failover (known after apply)

      + target_group_health {
          + dns_failover {
              + minimum_healthy_targets_count      = "1"
              + minimum_healthy_targets_percentage = "off"
            }
          + unhealthy_state_routing {
              + minimum_healthy_targets_count      = 1
              + minimum_healthy_targets_percentage = "off"
            }
        }

      + target_health_state (known after apply)
    }

  # module.MyEC2.aws_instance.ec2_main_1 will be created
  + resource "aws_instance" "ec2_main_1" {
      + ami                                  = "ami-098e39bafa7e7303d"
      + arn                                  = (known after apply)
      + associate_public_ip_address          = (known after apply)
      + availability_zone                    = (known after apply)
      + disable_api_stop                     = (known after apply)
      + disable_api_termination              = (known after apply)
      + ebs_optimized                        = (known after apply)
      + enable_primary_ipv6                  = (known after apply)
      + force_destroy                        = false
      + get_password_data                    = false
      + host_id                              = (known after apply)
      + host_resource_group_arn              = (known after apply)
      + iam_instance_profile                 = (known after apply)
      + id                                   = (known after apply)
      + instance_initiated_shutdown_behavior = (known after apply)
      + instance_lifecycle                   = (known after apply)
      + instance_state                       = (known after apply)
      + instance_type                        = "t3.micro"
      + ipv6_address_count                   = (known after apply)
      + ipv6_addresses                       = (known after apply)
      + key_name                             = (known after apply)
      + monitoring                           = (known after apply)
      + outpost_arn                          = (known after apply)
      + password_data                        = (known after apply)
      + placement_group                      = (known after apply)
      + placement_group_id                   = (known after apply)
      + placement_partition_number           = (known after apply)
      + primary_network_interface_id         = (known after apply)
      + private_dns                          = (known after apply)
      + private_ip                           = (known after apply)
      + public_dns                           = (known after apply)
      + public_ip                            = (known after apply)
      + region                               = "us-east-1"
      + secondary_private_ips                = (known after apply)
      + security_groups                      = (known after apply)
      + source_dest_check                    = true
      + spot_instance_request_id             = (known after apply)
      + subnet_id                            = "subnet-05c7ba45674f5c312"
      + tags                                 = {
          + "Name" = "ec2-main-1"
        }
      + tags_all                             = {
          + "Name" = "ec2-main-1"
        }
      + tenancy                              = (known after apply)
      + user_data                            = <<-EOT
            #!/bin/bash
            yum install -y httpd
            systemctl start httpd
            systemctl enable httpd
            echo "Server 1" > /var/www/html/index.html
        EOT
      + user_data_base64                     = (known after apply)
      + user_data_replace_on_change          = false
      + vpc_security_group_ids               = [
          + "sg-098d74bbeee626f28",
        ]

      + capacity_reservation_specification (known after apply)

      + cpu_options (known after apply)

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + instance_market_options (known after apply)

      + maintenance_options (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + primary_network_interface (known after apply)

      + private_dns_name_options (known after apply)

      + root_block_device (known after apply)

      + secondary_network_interface (known after apply)
    }

  # module.MyEC2.aws_instance.ec2_main_2 will be created
  + resource "aws_instance" "ec2_main_2" {
      + ami                                  = "ami-098e39bafa7e7303d"
      + arn                                  = (known after apply)
      + associate_public_ip_address          = (known after apply)
      + availability_zone                    = (known after apply)
      + disable_api_stop                     = (known after apply)
      + disable_api_termination              = (known after apply)
      + ebs_optimized                        = (known after apply)
      + enable_primary_ipv6                  = (known after apply)
      + force_destroy                        = false
      + get_password_data                    = false
      + host_id                              = (known after apply)
      + host_resource_group_arn              = (known after apply)
      + iam_instance_profile                 = (known after apply)
      + id                                   = (known after apply)
      + instance_initiated_shutdown_behavior = (known after apply)
      + instance_lifecycle                   = (known after apply)
      + instance_state                       = (known after apply)
      + instance_type                        = "t3.micro"
      + ipv6_address_count                   = (known after apply)
      + ipv6_addresses                       = (known after apply)
      + key_name                             = (known after apply)
      + monitoring                           = (known after apply)
      + outpost_arn                          = (known after apply)
      + password_data                        = (known after apply)
      + placement_group                      = (known after apply)
      + placement_group_id                   = (known after apply)
      + placement_partition_number           = (known after apply)
      + primary_network_interface_id         = (known after apply)
      + private_dns                          = (known after apply)
      + private_ip                           = (known after apply)
      + public_dns                           = (known after apply)
      + public_ip                            = (known after apply)
      + region                               = "us-east-1"
      + secondary_private_ips                = (known after apply)
      + security_groups                      = (known after apply)
      + source_dest_check                    = true
      + spot_instance_request_id             = (known after apply)
      + subnet_id                            = "subnet-0c4f0287287d6720e"
      + tags                                 = {
          + "Name" = "ec2-main-2"
        }
      + tags_all                             = {
          + "Name" = "ec2-main-2"
        }
      + tenancy                              = (known after apply)
      + user_data                            = <<-EOT
            #!/bin/bash
             yum install -y httpd
             systemctl start httpd
             systemctl enable httpd
             echo "Server 2" > /var/www/html/index.html
        EOT
      + user_data_base64                     = (known after apply)
      + user_data_replace_on_change          = false
      + vpc_security_group_ids               = [
          + "sg-098d74bbeee626f28",
        ]

      + capacity_reservation_specification (known after apply)

      + cpu_options (known after apply)

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + instance_market_options (known after apply)

      + maintenance_options (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + primary_network_interface (known after apply)

      + private_dns_name_options (known after apply)

      + root_block_device (known after apply)

      + secondary_network_interface (known after apply)
    }

Plan: 5 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + alb_dns_name     = (known after apply)

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

module.MyALB.aws_lb.main: Creating...
module.MyALB.aws_lb_target_group.main: Creating...
module.MyEC2.aws_instance.ec2_main_1: Creating...
module.MyEC2.aws_instance.ec2_main_2: Creating...
module.MyALB.aws_lb_target_group.main: Creation complete after 6s [id=arn:aws:elasticloadbalancing:us-east-1:660815084882:targetgroup/main-alb-tg/b1eed905ec94e1ac]
module.MyALB.aws_lb.main: Still creating... [00m10s elapsed]
module.MyEC2.aws_instance.ec2_main_2: Still creating... [00m10s elapsed]
module.MyEC2.aws_instance.ec2_main_1: Still creating... [00m10s elapsed]
module.MyEC2.aws_instance.ec2_main_1: Creation complete after 18s [id=i-0ee9c2ccf75e4ee4c]
module.MyEC2.aws_instance.ec2_main_2: Creation complete after 18s [id=i-0a8b2cee49d1ffcfe]
module.MyALB.aws_lb.main: Still creating... [00m20s elapsed]
module.MyALB.aws_lb.main: Still creating... [00m30s elapsed]
module.MyALB.aws_lb.main: Still creating... [00m40s elapsed]
module.MyALB.aws_lb.main: Still creating... [00m50s elapsed]
module.MyALB.aws_lb.main: Still creating... [01m00s elapsed]
module.MyALB.aws_lb.main: Still creating... [01m10s elapsed]
module.MyALB.aws_lb.main: Still creating... [01m20s elapsed]
module.MyALB.aws_lb.main: Still creating... [01m30s elapsed]
module.MyALB.aws_lb.main: Still creating... [01m40s elapsed]
module.MyALB.aws_lb.main: Still creating... [01m50s elapsed]
module.MyALB.aws_lb.main: Still creating... [02m00s elapsed]
module.MyALB.aws_lb.main: Still creating... [02m10s elapsed]
module.MyALB.aws_lb.main: Still creating... [02m20s elapsed]
module.MyALB.aws_lb.main: Creation complete after 2m30s [id=arn:aws:elasticloadbalancing:us-east-1:660815084882:loadbalancer/app/main-alb/9ffa26a0ff1ca04f]
module.MyALB.aws_lb_listener.http: Creating...
module.MyALB.aws_lb_listener.http: Creation complete after 2s [id=arn:aws:elasticloadbalancing:us-east-1:660815084882:listener/app/main-alb/9ffa26a0ff1ca04f/6c995ced9ded08fe]

Apply complete! Resources: 5 added, 0 changed, 0 destroyed.

Outputs:

PrivateSubnetIDs = [
  "subnet-05c7ba45674f5c312",
  "subnet-0c4f0287287d6720e",
]
PublicSubnetIDs = [
  "subnet-045033f7b315cd2e1",
  "subnet-027f3dd27bf339e96",
]
alb_dns_name = "main-alb-77338842.us-east-1.elb.amazonaws.com"
vpc_id = "vpc-0b179596c862f9a05"
