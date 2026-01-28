output "fixed_ip" {
  value = openstack_compute_instance_v2.vm.network[0].fixed_ip_v4
}

output "floating_ip" {
  value = openstack_networking_floatingip_v2.talos_floatingip.address
}

output "name" {
  value = openstack_compute_instance_v2.vm.name
}