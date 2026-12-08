variable "name" {
  type = string
}

variable "nodes" {
  type = number
}

resource "terraform_data" "node" {
  count = var.nodes
  input = "${var.name}-${count.index}"
}

output "node_count" {
  value = length(terraform_data.node)
}
