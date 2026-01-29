variable "nic" {
  description = "apne nic ki values dede bey"
  type = map(object({
    name = string
    location = string
    resource_group_name = string
    ip_name = string
    private_ip_address_allocation = string
    subnetid = string
  }))
}
variable "subnetdata" {}
variable "pipdata" {}