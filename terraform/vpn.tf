resource "aws_ec2_client_vpn_endpoint" "llm" {
  description            = "Personal LLM VPN"
  server_certificate_arn = var.vpn_server_cert_arn
  client_cidr_block      = "10.100.0.0/22" # VPN client IPs
  split_tunnel           = true            # Use split-tunnel so only VPC traffic goes through VPN


  authentication_options {
    type                       = "certificate-authentication"
    root_certificate_chain_arn = var.vpn_server_cert_arn
  }

  connection_log_options {
    enabled = false
  }

  tags = {
    Project = var.project_name
  }
}

# Associate VPN with private subnet
resource "aws_ec2_client_vpn_network_association" "llm" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.llm.id
  subnet_id              = aws_subnet.private.id
}

# Authorization to allow VPN clients to reach the VPC
resource "aws_ec2_client_vpn_authorization_rule" "llm" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.llm.id
  target_network_cidr    = aws_vpc.llm.cidr_block
  authorize_all_groups   = true
}

# Route so VPN clients can reach the VPC/subnets
resource "aws_ec2_client_vpn_route" "llm_vpc_route" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.llm.id
  destination_cidr_block = aws_vpc.llm.cidr_block
  target_vpc_subnet_id   = aws_subnet.private.id
  description            = "Default Route"
}
