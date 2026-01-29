variable "pip" {
  description = "apne pip ki values dede bey"
  type = map(object({
    name = string
    location = string
    resource_group_name = string
    allocation_method = string
    sku = string
  }))
}