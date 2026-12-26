# Cloud Computing - Assignment 02

## Student Information
- Name: Areeba Mahnoor Fatima
- Registration No: FA24B1-SE-044
- Semester: 5th
- GitHub: areebamahnoorfatima044

## Project Overview
This project implements a modular AWS infrastructure using
Terraform, Nginx and Apache. It demonstrates load balancing,
backend failover, HTTPS, caching, rate limiting, custom
error pages and automated backend health monitoring.

## Architecture

                  Client
                     |
                HTTP / HTTPS
                     |
                Nginx Proxy
                     |
          +----------+----------+
          |          |          |
        web-1      web-2      web-3
       Primary    Primary     Backup
        Apache     Apache     Apache

All four EC2 instances are deployed in a public subnet
within a VPC in ap-southeast-1a, Singapore.

## Technologies
- AWS EC2 and VPC
- Terraform
- Amazon Linux 2023
- Nginx and Apache
- Bash scripting
- OpenSSL
- GitHub Codespaces

## Prerequisites
- AWS lab account with valid permissions
- AWS CLI and Terraform
- GitHub Codespace
- SSH key pair
- Valid Amazon Linux 2023 AMI

## Terraform Modules

| Module | Purpose | Main Inputs | Main Outputs |
|---|---|---|---|
| networking | Subnet, IGW and main route table | VPC ID, CIDR, AZ | Subnet, IGW and route table IDs |
| security | Security groups | VPC ID, environment, client IP | Nginx and backend SG IDs |
| webserver | EC2 instances and key pairs | AMI, subnet, SG, instance type, script | Instance ID, public and private IP |

The VPC is created in the root module. The networking
module configures the public subnet, Internet Gateway
and VPC main route table.

## Security Group Rules
- SSH port 22: Restricted to Codespace public IP.
- Nginx HTTP port 80: Public access.
- Nginx HTTPS port 443: Public access.
- Backend HTTP port 80: Allowed from Nginx security group.

## Deployment Instructions

1. Configure AWS authentication for ap-southeast-1.
2. Verify the AWS identity and region.
3. Generate or verify the SSH key pair.
4. Copy terraform.tfvars.example to terraform.tfvars.
5. Verify the AMI and update the required variables.
6. Run the following commands:

    terraform init
    terraform fmt -recursive
    terraform validate
    terraform plan -out=assignment02.tfplan
    terraform apply assignment02.tfplan
    terraform output

## Terraform Outputs
- vpc_id
- subnet_id
- igw_id
- route_table_id
- nginx_public_ip
- nginx_instance_id
- backend_servers_info
- configuration_guide

## Nginx Configuration
The Nginx proxy distributes requests between web-1 and
web-2 using round-robin load balancing. Web-3 is configured
as a backup server.

The tested configuration is saved in config/nginx.conf.
Custom error pages are saved in config/errors/.

For redeployment, update the backend private IP addresses
using the latest Terraform outputs. Copy the configuration
and error pages to their respective locations on Nginx EC2.
Verify the SSL certificate matches the current public IP.
Run nginx -t before reloading Nginx.

## Testing and Results

| Feature | Observed Result |
|---|---|
| Load balancing | Requests served by web-1 and web-2 |
| Backend failover | web-2 served requests when web-1 stopped |
| Backup server | web-3 served requests when both primaries stopped |
| Service recovery | Primary servers resumed request handling |
| HTTPS | Verified using the self-signed certificate |
| HTTP redirection | HTTP 301 returned |
| Caching | Cache MISS and HIT observed |
| Custom 404 | Custom Page Not Found response verified |
| Custom 502 | Custom Bad Gateway response verified |
| Rate limiting | 6 accepted and 14 rejected out of 20 requests |
| Health monitoring | Backend failure and recovery detected |

A custom 503 page was also configured.

## Rate Limiting
The backend-check endpoint is limited to five requests
per second per client IP with a burst allowance of five.
Excessive requests receive HTTP 429 responses.

## Health Monitoring
The scripts/health-check.sh script monitors all three
backend servers and records their health status.
A 30-second delay is used between monitoring cycles.

Update backend private IPs before redeployment.
Run the script on Nginx EC2 with appropriate permissions.
Failure alerts are logged automatically. Service recovery
is performed manually.

## Log Locations
- Nginx access log: /var/log/nginx/access.log
- Nginx error log: /var/log/nginx/error.log
- Backend health log: /var/log/backend-health.log
- Cloud-init log: /var/log/cloud-init-output.log
- Nginx cache: /var/cache/nginx/

## Troubleshooting
- Check AWS authentication and region.
- Verify security group rules and current IP addresses.
- Check Apache and Nginx service status.
- Validate Nginx configuration using nginx -t.
- Inspect error logs for backend connection failures.
- Verify the SSL certificate matches the current public IP.

## Limitations
The infrastructure uses a single Nginx proxy and one
Availability Zone. Backend failover improves availability
but does not provide complete infrastructure redundancy.
The SSL certificate is self-signed.

## Cleanup Instructions
After completing all tests and collecting screenshots:

    terraform destroy
    terraform state list

Verify that the AWS resources have been removed.
Do not commit private keys, credentials, Terraform state
files or sensitive variable files.

## Conclusion
The project demonstrates modular infrastructure deployment
and practical implementation of reverse proxying, load
balancing, caching, HTTPS, backend failover, rate limiting
and automated health monitoring using AWS and Terraform.
