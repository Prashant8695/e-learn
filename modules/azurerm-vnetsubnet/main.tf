resource "azurerm_virtual_network" "vnet" {
    for_each= var.vnet
    name = each.value.name
    address_space = each.value.address_space
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    tags = each.value.tags
}

resource "azurerm_subnet" "subnet" {
    depends_on = [ azurerm_virtual_network.vnet ]
    for_each= var.subnet
    name = each.value.name
    resource_group_name = each.value.resource_group_name
    virtual_network_name = each.value.virtual_network_name
    address_prefixes = each.value.address_prefixes
}

