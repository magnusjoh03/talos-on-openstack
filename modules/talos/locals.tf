locals {
  control_plane_endpoints = [
    for controlplane in var.node_info.controlplane : controlplane.ip
  ]
  worker_endpoints = [
    for worker in var.node_info.workers : worker.ip
  ]
  all_endpoints              = concat(local.control_plane_endpoints, local.worker_endpoints)
  main_controlplane_endpoint = local.control_plane_endpoints[0]
}