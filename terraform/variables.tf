variable "mysql_root_password" {
  description = "Senha do usuário root do MYSQL"
  type        = string
  sensitive   = true
}

variable "mysql_database" {
  description = "Nome do banco de dados"
  type        = string
}