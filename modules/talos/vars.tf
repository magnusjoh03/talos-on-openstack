variable "cluster_name" {
  type        = string
  description = "Name of cluster"
}

variable "node_info" {
  type = map(
    map(
      object({
        name = string
        ip   = string
      })
    )
  )
  description = "Map of objects for each node type and node containing hostname and IP of nodes"
}

variable "controlplane_patches" {
  type        = list(string)
  description = "List of YAML patch contents for control plane nodes"
}

variable "worker_patches" {
  type        = list(string)
  description = "List of YAML patch contents for worker nodes"
}