variable "vnet" {
    description = "apne vnet ki values dede bey"
    type = map(object({
        name                 = string
        address_space        = list(string)
        location             = string
        resource_group_name  = string
        tags                 = map(string)
    }))
}

variable "subnet" {
    description = "apne subnet ki values dede bey"
    type = map(object({
        name = string
        resource_group_name = string
        virtual_network_name = string
        address_prefixes = list(string)
    }))
}