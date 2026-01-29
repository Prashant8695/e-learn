module "rg" {
  source = "../../modules/azurerm-rg"
  rgs    = var.rgs
}

module "vnetsubnet" {
  source     = "../../modules/azurerm-vnetsubnet"
  vnet       = var.vnet
  subnet     = var.subnet
  depends_on = [module.rg]
}

module "pip" {
  source     = "../../modules/azurerm-pip"
  pip        = var.pip
  depends_on = [module.rg]
}

module "nic" {
  source     = "../../modules/azurerm-nic"
  nic        = var.nic
  subnetdata = var.subnet
  pipdata    = var.pip
  depends_on = [module.rg, module.pip, module.vnetsubnet]
}