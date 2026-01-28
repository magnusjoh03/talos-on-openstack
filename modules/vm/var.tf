variable "name" {
  description = "The name of the VM instance"
  type        = string
}
variable "image_id" {
  description = "The ID of the image to use for the VM instance"
  type        = string
}
variable "flavor_id" {
  description = "The flavor ID to use for the VM instance"
  type        = string
}
variable "security_groups" {
  description = "A list of security groups to assign to the VM instance"
  type        = list(string)
}
variable "network_uuid" {
  description = "The UUID of the network to attach the VM instance to"
  type        = string
}
variable "fixed_ip" {
  description = "The fixed IPv4 address to assign to the VM instance"
  type        = string
}