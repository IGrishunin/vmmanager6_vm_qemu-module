locals {
  vm_name     = length(var.name) > 0 ? var.name : random_pet.vm_name.id
  domain_name = "${local.vm_name}.${var.org_domain}"
  domain      = length(var.domain) > 0 ? var.domain : local.domain_name
  password    = length(var.password) > 0 ? var.password : random_password.vm_adm_password.result
  # ip_count    = var.ippool != null && var.ip_count == null ? 1 : var.ip_count
}
