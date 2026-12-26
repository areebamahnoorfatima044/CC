output "vpc_id" {
  value = aws_vpc.myapp_vpc.id
}

output "subnet_id" {
  value = module.networking.subnet_id
}

output "igw_id" {
  value = module.networking.igw_id
}

output "route_table_id" {
  value = module.networking.route_table_id
}

output "nginx_public_ip" {
  value = module.nginx_server.public_ip
}

output "nginx_instance_id" {
  value = module.nginx_server.instance_id
}

output "backend_servers_info" {
  value = {
    for name, server in module.backend_servers : name => {
      instance_id = server.instance_id
      private_ip  = server.private_ip
      public_ip   = server.public_ip
    }
  }
}

output "configuration_guide" {
  value = <<-GUIDE
    Nginx HTTPS: https://${module.nginx_server.public_ip}
    Primary web-1: ${module.backend_servers["web-1"].private_ip}:80
    Primary web-2: ${module.backend_servers["web-2"].private_ip}:80
    Backup web-3: ${module.backend_servers["web-3"].private_ip}:80
  GUIDE
}
