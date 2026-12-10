terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "app_name" {
  type        = string
  description = "Nom de l'application"
  default     = "fastapi-app"
}

variable "image" {
  type        = string
  description = "Image Docker de l'application"
  default     = "fastapi-app:local"
}

resource "local_file" "deploy_info" {
  filename = "${path.module}/deploy-info.txt"
  content  = "app=${var.app_name}\nimage=${var.image}\n"
}

output "app_name" {
  value = var.app_name
}