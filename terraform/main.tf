terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "api" {
  name = "api-produtos:latest"

  build {
    context = ".."
  }

  triggers = {
    dockerfile = filemd5("../Dockerfile")
    package    = filemd5("../package.json")
  }
}

resource "docker_container" "api" {
  name  = "container-produtos"
  image = docker_image.api.image_id

  ports {
    internal = 3000
    external = 3000
  }
}

resource "docker_network" "produtos" {
  name = "produtos-network"
}

resource "docker_volume" "mysql_data" {
  name = "mysql-produtos-data"
}

resource "docker_container" "mysql" {
  name  = "mysql-produtos"
  image = "mysql:8.0"

  env = ["MYSQL_ROOT_PASSWORD=root", "MYSQL_DATABASE=produtos"]

  networks_advanced {
    name = docker_network.produtos.name
  }

  volumes {
    volume_name    = docker_volume.mysql_data.name
    container_path = "/var/lib/mysql"
  }
}