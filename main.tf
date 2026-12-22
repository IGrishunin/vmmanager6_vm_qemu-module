resource "random_pet" "vm_name" {
  length    = var.random_pet_length
  separator = var.random_pet_separator
}

resource "random_password" "vm_adm_password" {
  length           = var.random_password_length
  special          = var.random_password_special
  override_special = var.random_password_override_special
  min_lower        = var.random_password_min_lower
  min_upper        = var.random_password_min_upper
  min_numeric      = var.random_password_min_numeric
  min_special      = var.random_password_min_special

  lifecycle {
    precondition {
      condition     = (var.random_password_min_lower + var.random_password_min_upper + var.random_password_min_numeric + var.random_password_min_special) <= var.random_password_length
      error_message = "Сумма значений min_lower; min_upper; min_numeric; min_special не должна быть больше значения length."
    }
  }
}

resource "vmmanager6_vm_qemu" "vm" {
  name          = local.vm_name
  os            = var.os
  password      = local.password
  domain        = local.domain
  desc          = var.desc
  node          = var.node
  cluster       = var.cluster
  anti_spoofing = var.anti_spoofing
  account       = var.account
  cores         = var.cores
  memory        = var.memory

  dynamic "disks" {
    for_each = var.disks

    content {
      disk_id     = disks.value.disk_id
      name        = disks.value.name
      size_mib    = disks.value.size_mib
      boot_order  = disks.value.boot_order
      bus         = disks.value.bus
      expand_part = disks.value.expand_part
      storage     = disks.value.storage
      is_main     = disks.value.is_main
    }
  }
  cpu_mode              = var.cpu_mode
  efi_boot              = var.efi_boot
  gpu_passthrough_count = var.gpu_passthrough_count
  preset                = var.preset
  hot_plug              = var.hot_plug
  live_resize           = var.live_resize
  is_protected          = var.is_protected
  extended_protection   = var.extended_protection

  dynamic "custom_interfaces" {
    for_each = var.custom_interfaces
    content {
      bridge   = custom_interfaces.value.bridge
      dynamic "ips" {
        for_each = custom_interfaces.value.ips == null ? [] : custom_interfaces.value.ips
        content {
          ippool   = ips.value.ippool
          ip_count = ips.value.ip_count
          ip_name  = ips.value.ip_name
        }
      }
    }
  }

  dynamic "vxlan" {
    for_each = var.vxlan
    content {
      id          = vxlan.value.id
      ipnet       = vxlan.value.ipnet
      ipv4_number = vxlan.value.ipv4_number
    }
  }

  dynamic "recipes" {
    for_each = var.recipes
    iterator = recipe_item

    content {
      recipe = recipe_item.value.recipe

      dynamic "recipe_params" {
        for_each = recipe_item.value.recipe_params
        iterator = recipe_param

        content {
          name  = recipe_param.value.name
          value = recipe_param.value.value
        }
      }
    }
  }

  dynamic "firewall_rules" {
    for_each = var.firewall_rules
    content {
      direction = firewall_rules.value.direction
      ports     = firewall_rules.value.ports
      action    = firewall_rules.value.action
    }
  }

  lifecycle {
    precondition {
      condition     = length(var.disks) > 0 || var.preset != null
      error_message = "Задайте либо disks, либо preset."
    }
    precondition {
      condition     = var.preset == null || (var.cores == null && var.memory == null && var.cpu_mode == null && length(var.disks) == 0)
      error_message = "Нельзя одновременно указывать preset и cores/memory/disks."
    }
    precondition {
      condition = var.extended_protection == false || (var.extended_protection == true && var.is_protected == true)
      error_message = "is_protected не может быть false, если extended_protection указан true"
    }
    prevent_destroy = var.prevent_destroy
  }
}
