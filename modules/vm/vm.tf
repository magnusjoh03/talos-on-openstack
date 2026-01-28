resource "openstack_networking_floatingip_v2" "talos_floatingip" {
  pool    = "provider"
}

resource "openstack_compute_instance_v2" "vm" {
  name            = var.name
  image_id        = var.image_id
  flavor_id       = var.flavor_id
  security_groups = var.security_groups

  network {
    uuid = var.network_uuid
    fixed_ip_v4 = var.fixed_ip
  }
}

resource "openstack_compute_floatingip_associate_v2" "talos_ikt210_g00_floatingip_associate" {
    floating_ip = openstack_networking_floatingip_v2.talos_floatingip.address
    instance_id = openstack_compute_instance_v2.vm.id
    fixed_ip   = openstack_compute_instance_v2.vm.network[0].fixed_ip_v4
}