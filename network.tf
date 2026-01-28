resource "openstack_networking_network_v2" "talos_network" {
    name = "talos_network"
    admin_state_up = "true"
    port_security_enabled = "true"
}
resource "openstack_networking_subnet_v2" "talos_subnet" {
    name            = "talos_subnet"
    network_id      = openstack_networking_network_v2.talos_network.id
    allocation_pool {
    start = "10.80.0.30"
    end   = "10.80.0.250"
    }
    dns_nameservers = ["158.37.218.20", "158.37.218.21", "158.37.242.20", "158.37.242.21", "128.39.54.10"]
    cidr            = "10.80.0.0/24"
    gateway_ip      = "10.80.0.1"
}
resource "openstack_networking_router_v2" "talos_router" {
    name = "talos_router"
    admin_state_up = "true"
    external_network_id = "9992655d-0892-4fe0-8a62-d9dac9044be2"
}
resource "openstack_networking_router_interface_v2" "talos_router_interface" {
    router_id = openstack_networking_router_v2.talos_router.id
    subnet_id = openstack_networking_subnet_v2.talos_subnet.id
}