variable "rgs" {
  description = "apne rg ki values dede bey"
  type = map(object({
    name     = string
    location = string
    tags     = map(string)
  }))
}
