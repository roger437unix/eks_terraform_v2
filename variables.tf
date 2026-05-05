variable "cluster_name" {
  type        = string
  description = "Informe o nome do cluster EKS"
}

variable "qtde_nodes" {
  type        = number
  description = "Quantidade de nodes? [>0 && <4]"

  validation {
    condition     = var.qtde_nodes > 0 && var.qtde_nodes < 4
    error_message = "*** Qtde de cluster deve ser maior que zero e menor que quatro"
  }
}

variable "region" {
  description = "Região da AWS"
  type        = string
  default     = "us-east-1"
}

variable "cluster_role_arn" {
  description = "ARN da role do cluster"
  type        = string
}

variable "node_role_arn" {
  description = "ARN da role dos nodes"
  type        = string
}

variable "subnet_ids" {
  description = "Lista de subnets"
  type        = list(string)
}

variable "instance_types" {
  description = "Tipos de instância"
  type        = list(string)
  default     = ["t3.medium"]
}
