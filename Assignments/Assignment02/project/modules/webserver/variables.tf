variable "env_prefix" {
  description = "Environment naming prefix"
  type        = string
}
variable "instance_name" {
  description = "EC2 instance name"
  type        = string
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}
variable "ami_id" {
  description = "Amazon Linux AMI ID"
  type        = string
}
variable "availability_zone" {
  description = "Availability zone"
  type        = string
}
variable "subnet_id" {
  description = "Public subnet ID"
  type        = string
}
variable "security_group_id" {
  description = "Security group ID"
  type        = string
}
variable "public_key" {
  description = "SSH public key path"
  type        = string
}
variable "script_path" {
  description = "User Data script path"
  type        = string
}
variable "instance_suffix" {
  description = "Unique instance suffix"
  type        = string
}
variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}
