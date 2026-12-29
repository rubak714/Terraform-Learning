terraform {
  required_version = ">= 1.7, < 2.0"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.6"
    }
  }
}

variable "host_port" {
  type        = number
  default     = 8080
  description = "Unprivileged TCP port on this computer."
  validation {
    condition     = var.host_port == floor(var.host_port) && var.host_port >= 1024 && var.host_port <= 65535
    error_message = "Choose a whole number from 1024 to 65535."
  }
}

resource "docker_image" "web" {
  name         = "nginx:stable-alpine"
  keep_locally = true
}

resource "docker_container" "web" {
  name  = "rubaiya-nginx-lab"
  image = docker_image.web.image_id
  ports {
    ip       = "127.0.0.1"
    internal = 80
    external = var.host_port
  }
}

output "url" {
  value = "http://127.0.0.1:${var.host_port}"
}
