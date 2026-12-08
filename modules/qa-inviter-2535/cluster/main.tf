variable "name" {
  type = string
}

variable "nodes" {
  type    = number
  default = 2
}

module "nodes" {
  source = "./modules/nodes"
  name   = var.name
  nodes  = var.nodes
}

output "node_count" {
  value = module.nodes.node_count
}

variable "label" {
  type    = string
  default = "none"
}

output "label" {
  value = var.label
}
