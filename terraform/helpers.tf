# Helper outputs with suggested Terraform commands for VPN/SG management

output "vpn_management_commands" {
  value       = <<EOF
# Targeted plan/apply (run these after `terraform init`)
terraform plan -target=aws_ec2_client_vpn_route.llm_vpc_route \
  -target=aws_ec2_client_vpn_authorization_rule.llm \
  -target=aws_security_group.llm -out vpn-changes.plan

terraform apply "vpn-changes.plan"

# If resources were created outside Terraform, import them:
terraform import aws_ec2_client_vpn_endpoint.llm <cvpn-endpoint-id>
terraform import aws_subnet.private <subnet-id>
terraform import aws_security_group.llm <sg-id>
EOF
  description = "Commands for managing VPN routing and security group via Terraform (copy/paste)"
}

output "vpn_client_cidr" {
  value       = try(aws_ec2_client_vpn_endpoint.llm.client_cidr_block, "10.100.0.0/22")
  description = "Client VPN CIDR block (example: 10.100.0.0/22)"
}

output "llm_vpc_cidr" {
  value       = aws_vpc.llm.cidr_block
  description = "VPC CIDR block for the LLM deployment"
}
