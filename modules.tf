locals {
    controlplane_specs = {
        image_id        = "ac950eec-2d25-4233-9b6e-d2da299727e8"
        flavor_id       = "20"
        count           = 3
        security_groups = [openstack_networking_secgroup_v2.talos_sec_group.id]
        network_uuid    = openstack_networking_network_v2.talos_network.id
        fixed_ips       = ["10.80.0.110", "10.80.0.111", "10.80.0.112"]
    }
    worker_specs = {
        image_id        = "ac950eec-2d25-4233-9b6e-d2da299727e8"
        flavor_id       = "20"
        count           = 0
        security_groups = [openstack_networking_secgroup_v2.talos_sec_group.id]
        network_uuid    = openstack_networking_network_v2.talos_network.id
        fixed_ips       = []
    }
        talos = {
        cluster_name = "talos_cluster"
        patches = {
          controlplane = [
            file("${path.module}/talos_patches/image.yaml"),
            file("${path.module}/talos_patches/cilium.yaml"),
            file("${path.module}/talos_patches/network.yaml"),
            file("${path.module}/talos_patches/scheduling.yaml")  
          ]
          worker = [
            file("${path.module}/talos_patches/image.yaml"),
            file("${path.module}/talos_patches/cilium.yaml"),
            file("${path.module}/talos_patches/network.yaml"),
            file("${path.module}/talos_patches/scheduling.yaml")
          ]
        }
        node_info = {
            controlplane = {
                controplanes_1 = {
                    ip = module.vm_controlplane[0].floating_ip
                    name = module.vm_controlplane[0].name
                }
                controplanes_2 = {
                    ip = module.vm_controlplane[1].floating_ip
                    name = module.vm_controlplane[1].name
                }
                controplanes_3 = {
                    ip = module.vm_controlplane[2].floating_ip
                    name = module.vm_controlplane[2].name
                }
            }
            workers = {
                # workers_1 = {
                #     ip = module.vm_worker[0].fixed_ip
                #     name = module.vm_worker[0].name
                # }
            }
        }
    }
}

module "vm_controlplane" {
    source = "./modules/vm"
    name                = "controlplane-${count.index + 1}"

    count               = local.controlplane_specs.count
    fixed_ip            = local.controlplane_specs.fixed_ips[count.index]
    image_id            = local.controlplane_specs.image_id
    flavor_id           = local.controlplane_specs.flavor_id
    security_groups     = local.controlplane_specs.security_groups
    network_uuid        = local.controlplane_specs.network_uuid
}
# module "vm_worker" {
#     source = "./modules/vm"
#     name                = "worker-${count.index + 1}"

#     count               = local.worker_specs.count
#     fixed_ip            = local.worker_specs.fixed_ips[count.index]
#     image_id            = local.worker_specs.image_id
#     flavor_id           = local.worker_specs.flavor_id
#     security_groups     = local.worker_specs.security_groups
#     network_uuid        = local.worker_specs.network_uuid
# }
module "talos_cluster" {
    source = "./modules/talos"

    depends_on = [
        module.vm_controlplane,
        # module.vm_worker
    ]

    cluster_name      = local.talos.cluster_name
    node_info         = local.talos.node_info
    controlplane_patches = local.talos.patches.controlplane
    worker_patches       = local.talos.patches.worker
}
output "talosconfig" {
  value     = module.talos_cluster.talosconfig
  sensitive = true
}
output "kubeconfig" {
  value     = module.talos_cluster.kubeconfig
  sensitive = true
}