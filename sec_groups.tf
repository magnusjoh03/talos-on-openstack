resource "openstack_networking_secgroup_v2" "talos_sec_group" {
  name = "ikt210-g00-secgroup-talos"
}

resource "openstack_networking_secgroup_rule_v2" "_allow_all_ingress_ipv4" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = null
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.talos_sec_group.id
}

resource "openstack_networking_secgroup_rule_v2" "_allow_all_ingress_ipv6" {
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = null
  remote_ip_prefix  = "::/0"
  security_group_id = openstack_networking_secgroup_v2.talos_sec_group.id
}
