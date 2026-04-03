variable "region" {
  default = "us-east-1"
}

variable "home_cidrs" {
  type = list(string)
}
