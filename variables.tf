#=============================
# Переменные для генерации имени ВМ
#=============================
variable "random_pet_length" {
  type        = number
  description = "Количество слов в имени"
  default     = 3
  nullable    = false

  validation {
    condition = var.random_pet_length > 0
    error_message = "random_pet_length должен быть больше 0"
  }
}
variable "random_pet_separator" {
  type        = string
  description = "Разделитель между словами"
  default     = "-"
  nullable    = false
}
#=============================
# Переменные для генерации Пароля Администратора ВМ
#=============================
variable "random_password_length" {
  type        = number
  description = "Длинна пароля Администратора ВМ"
  default     = 16
  nullable    = false

  validation {
    condition     = var.random_password_length > 0
    error_message = "Значение length должно быть больше, чем 0"
  }
}
variable "random_password_special" {
  type        = bool
  description = "Использовать специальные символы в пароле Администратора ВМ"
  default     = true
  nullable    = false
}
variable "random_password_override_special" {
  type        = string
  description = "Разрешённые специальные символы для генерации в пароле Администратора ВМ"
  default     = "!@#$%&*()-_=+[]{}<>:?"
  nullable    = false

  validation {
    condition     = can(regex("^[!@#$%&*()\\-_=+\\[\\]{}<>:?]+$", var.random_password_override_special))
    error_message = "Строка может содрежать следующие символы: !@#$%&*()-_=+[]{}<>:?"
  }
}
variable "random_password_min_lower" {
  type        = number
  description = "Минимальное количество символов в нижнем регистре в генерируемом пароле ВМ"
  default     = 0
  nullable    = false

  validation {
    condition = var.random_password_min_lower >= 0
    error_message = "random_password_min_lower не может быть отрицательным значением"
  }
}
variable "random_password_min_upper" {
  type        = number
  description = "Минимальное количество символов в верхнем регистре в генерируемом пароле ВМ"
  default     = 0
  nullable    = false

  validation {
    condition = var.random_password_min_upper >= 0
    error_message = "random_password_min_upper не может быть отрицательным значением"
  }
}
variable "random_password_min_numeric" {
  type        = number
  description = "Минимальное количество цифр в генерируемом пароле ВМ"
  default     = 0
  nullable    = false

  validation {
    condition = var.random_password_min_numeric >= 0
    error_message = "random_password_min_numeric не может быть отрицательным значением"
  }
}
variable "random_password_min_special" {
  type        = number
  description = "Минимальное количество специальных символов в генерируемом пароле ВМ"
  default     = 0
  nullable    = false

  validation {
    condition = var.random_password_min_special >= 0
    error_message = "random_password_min_special не может быть отрицательным значением"
  }
}
#=============================
# Переменные для создания ВМ
#=============================
variable "name" {
  type        = string
  description = "Имя ВМ. Если не указано, то генерируется случайное название"
  default     = ""
  nullable    = false
}
variable "os" {
  type        = number
  description = "id Шаблона операционной системы"
  default     = 1
  nullable    = false 

  validation {
    condition = var.os > 0
    error_message = "os должен быть больше 0"
  }
}
variable "password" {
  type        = string
  description = "Пароль Администратора ВМ. Если не указано, то генерируется случайный пароль"
  default     = ""
  sensitive   = true
  nullable    = false
}
variable "org_domain" {
  type        = string
  description = "Суффикс домена организации. Например: example.com. Не используется, если явно указан domain"
  default     = "example.com"
  nullable    = false
}
variable "domain" {
  type        = string
  description = "Доменное имя ВМ"
  default     = ""
  nullable    = false
}
variable "desc" {
  type        = string
  description = "Описание ВМ"
  default     = "Terraform based VM"
  nullable    = false
}
variable "node" {
  type        = number
  description = "Узел развёртывания ВМ. Если не указано, то выбирается автоматически"
  default     = null
  nullable    = true

  validation {
    condition = var.node == null || var.node >= 0
    error_message = "node не может быть отрицательным значением"
  }
}
variable "cluster" {
  type        = number
  description = "ID кластера. Если не указано, то выбирается кластер по умолчанию"
  default     = null
  nullable    = true

  validation {
    condition = var.cluster == null || var.cluster > 0
    error_message = "cluster должен быть больше 0"
  }
}
variable "anti_spoofing" {
  type        = bool
  description = "Защиты от IP/MAC-спуфинга на сетевом интерфейсе ВМ"
  default     = true
  nullable    = false
}
variable "account" {
  type        = number
  description = "ID пользователя - владельца ВМ"
  default     = null
  nullable    = true

  validation {
    condition = var.account == null || var.account > 0
    error_message = "account должен быть больше 0"
  }
}
variable "cores" {
  type        = number
  description = "Количество vCPU. Если не указано, то используется 1 vCPU"
  default     = null
  nullable    = true

  validation {
    condition     = var.cores == null || (var.cores >= 1 && var.cores <= 240)
    error_message = "Количество vCPU должно быть в диапазоне от 1 до 240 vCPU"
  }
}
variable "memory" {
  type        = number
  description = "Количество RAM в Mb. Если не указано, то используется 512 Mb"
  default     = null
  nullable    = true

  validation {
    condition     = var.memory == null || (var.memory >= 512 && var.memory <= 4194304)
    error_message = "Количество RAM должно быть в диапазоне от 512 до 4194304 Mb"
  }
}
variable "disks" {
  type = list(object({
    disk_id     = optional(number)
    name        = optional(string)
    size_mib    = optional(number)
    boot_order  = optional(number)
    bus         = optional(string)
    expand_part = optional(string)
    storage     = optional(number)
    is_main     = optional(bool)
  }))
  description = "Описание создаваемых дисков на ВМ. Хотя бы 1 диск должен быть указан, если не указан preset"
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for k in var.disks : k.storage == null || k.storage >= 0
    ])
    error_message = "storage не может быть отрицательным значением"
  }
  validation {
    condition = alltrue([
      for k in var.disks: k.disk_id == null || k.disk_id > 0
    ])
    error_message = "disk_id должен быть больше 0"
  }
  validation {
    condition = alltrue([
      for k in var.disks : k.bus == null || contains(["virtio", "scsi", "ide", "sata"], k.bus)
    ])
    error_message = "Значение bus может включать только: virtio, scsi, ide, sata"
  }
  validation {
    condition = alltrue([
      for k in var.disks : k.expand_part == null || can(regex("^[a-zA-Z0-9-_/]+$", k.expand_part))
    ])
    error_message = "Название раздела для увеличения должно содержать только латинские буквы, цифры или символы -_/"
  }
  validation {
    condition = alltrue([
      for k in var.disks :
      k.name == null || can(regex("^[a-zA-Z0-9][a-zA-Z0-9-_.]+$", k.name))
    ])
    error_message = "Название диска должна состоять как минимум из двух символов"
  }
  validation {
    condition = alltrue([
      for k in var.disks : (
        k.size_mib == null || k.size_mib >= 1024 && k.size_mib <= 9437184
      )
    ])
    error_message = "Размер диска должен быть в диапазоне от 1024 до 9437184 Mb"
  }
  validation {
    condition = length([
      for k in var.disks : k.boot_order if k.boot_order != null
      ]) == length(distinct([
        for k in var.disks : k.boot_order if k.boot_order != null
    ]))
    error_message = "Значения boot_order у дисков не должны повторяться"
  }
  validation {
    condition = length(distinct([
      for i, k in var.disks :
      (k.boot_order == null || k.boot_order == 0) ? i + 1 : k.boot_order
    ])) == length(var.disks)
    error_message = "Значения boot_order не должны повторяться с учётом авто-нумерации по порядку."
  }
  validation {
    condition = alltrue([
      for k in var.disks : k.disk_id != null || (k.size_mib != null && k.size_mib > 0)
    ])
    error_message = "Для нового диска (без disk_id) нужно указать size_mib > 0."
  }
  validation {
    condition = length([
      for k in var.disks : k.is_main if k.is_main == true
      ]) == length(distinct([
        for k in var.disks : k.is_main if k.is_main == true
    ]))
    error_message = "Значение is_main = true может быть указано только для одного диска"
  }
  validation {
    condition = length(var.disks) == 0 || (
      var.disks[0].boot_order == null || var.disks[0].boot_order == 1
    )
    error_message = "Первый диск в списке должен быть загрузочным (boot_order = 1 или не задан) — на него устанавливается ОС."
  }
}
variable "cpu_mode" {
  type        = string
  description = "Режим работы CPU. Допустимые значения: default, host-model, host-passthrough"
  default     = "default"
  nullable    = false

  validation {
    condition     = contains(["host-model", "default", "host-passthrough"], var.cpu_mode)
    error_message = "Использовано недопустимое значение. Допустимые значения: default, host-model, host-passthrough"
  }
}
variable "efi_boot" {
  type        = bool
  description = "Режим загрузки ВМ: false - Legacy BIOS, true - UEFI"
  default     = false
  nullable    = false
}
variable "gpu_passthrough_count" {
  type        = number
  description = "Количество GPU, пробрасываемых в ВМ: 0 - проброс выключен (по умолчанию). Изменение значения приводит к пересозданию ВМ"
  default     = 0
  nullable    = false

  validation {
    condition     = var.gpu_passthrough_count >= 0 && var.gpu_passthrough_count <= 8
    error_message = "Количество GPU должно быть в диапазоне от 0 до 8"
  }
}
variable "preset" {
  type        = number
  description = "id конфигурации ВМ. Конфигурация переопределяет настройки cores/memory/cpu_mode/disks/gpu_passthrough_count, заданные выше. Указывайте preset ТОЛЬКО если не задаёте cores/memory/cpu_mode/disks/gpu_passthrough_count вручную."
  default     = null
  nullable    = true

  validation {
    condition     = var.preset == null || var.preset >= 0
    error_message = "Preset не может быть отрицательным значением"
  }
}
variable "custom_interfaces" {
  type = list(object({
    bridge   = string
    ips = optional(list(object({
      ip_name  = optional(string)
      ippool   = optional(number)
      ip_count = optional(number)
    })))
  }))
  description = "Сетевой интерфейс: несколько IP-адресов можно задать вручную (блоки ips с ip_name), либо выделить из пула (блоки ips с ippool). Если не указано, то создаётся интерфейс по умолчанию без IP"
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for k in var.custom_interfaces : alltrue([
        for ip in (k.ips == null ? [] : k.ips): ip.ippool == null || ip.ippool >= 0
      ])
    ])
    error_message = "ippool не может быть отрицательным значением"
  }
  validation {
    condition = alltrue([
      for k in var.custom_interfaces : alltrue([
        for ip in (k.ips == null ? [] : k.ips): ip.ip_count == null || ip.ip_count > 0
      ])
    ])
    error_message = "ip_count должен быть больше 0"
  }
  validation {
    condition = alltrue([
      for k in var.custom_interfaces : alltrue([
        for ip in (k.ips == null ? [] : k.ips) : (
          (ip.ippool != null && ip.ip_count != null && ip.ip_name == null) ||
          (ip.ippool == null && ip.ip_count == null && ip.ip_name != null) ||
          (ip.ippool != null && ip.ip_count == null && ip.ip_name == null)
        )  
      ])
    ])
    error_message = "Нельзя одновременно указывать ippool/ip_count и ip_name. Укажите либо ippool и ip_count, либо ip_name"
  }
  validation {
    condition = length(flatten([
      for k in var.custom_interfaces : [
        for ip in (k.ips == null ? [] : k.ips) : ip.ip_name
        if ip.ip_name != null
      ]
    ])) == length(distinct(flatten([
      for k in var.custom_interfaces : [
        for ip in (k.ips == null ? [] : k.ips) : ip.ip_name
        if ip.ip_name != null
      ]
    ])))
    error_message = "Нельзя указывать одинаковые ip_name для интерфейсов"
  }
  validation {
    condition = alltrue([
      for k in var.custom_interfaces :
      length([for ip in (k.ips == null ? [] : k.ips) : ip.ippool if ip.ippool != null])
      == length(distinct([for ip in (k.ips == null ? [] : k.ips) : ip.ippool if ip.ippool != null]))
    ])
    error_message = "Нельзя указывать одинаковые ippool в пределах одного интерфейса."
  }
  validation {
    condition = alltrue([
      for k in var.custom_interfaces : alltrue([
        for ip in k.ips == null ? [] : k.ips : ip.ip_name == null ||
        can(cidrhost("${ip.ip_name}/32", 0))
      ])
    ])
    error_message = "ip_name в блоках ips должен быть валидным CIDR"
  }
  validation {
    condition = length([
      for k in var.custom_interfaces : k.bridge if k.bridge != null
    ]) == length(distinct([
      for k in var.custom_interfaces : k.bridge if k.bridge != null
    ]))
    error_message = "Нельзя привязывать разные интерфейсы к одному bridge"
  }
}
variable "vxlan" {
  type = list(object({
    id          = number
    ipnet       = number
    ipv4_number = optional(number, 1)
  }))
  description = "Подключение ВМ к сети VxLAN (можно использовать вместо или вместе с custom_interfaces)"
  default     = []
  nullable    = false
  validation {
    condition = length([
      for k in var.vxlan : k.ipnet if k.ipnet != null
      ]) == length(distinct([
        for k in var.vxlan : k.ipnet if k.ipnet != null
    ]))
    error_message = "Нельзя указать несколько одинаковых ipnet"
  }
}

variable "recipes" {
  type = list(object({
    recipe = number
    recipe_params = optional(list(object({
      name  = optional(string)
      value = optional(string)
    })), [])
  }))
  description = "Скрипт, выполняемый при создании ВМ, и его параметры"
  default     = []
  nullable    = false
}

variable "firewall_rules" {
  type = list(object({
    direction = string
    ports     = string
    action    = optional(string, "drop")
  }))
  description = "Блокировка портов ВМ на файрволе узла. in — destination-порт, out — source-порт. ports: \"25\" или \"137-139\""
  default     = []
  nullable    = false

  validation {
    condition     = alltrue([for k in var.firewall_rules : contains(["in", "out"], k.direction)])
    error_message = "direction может быть только in или out."
  }
  validation {
    condition = alltrue([
      for k in var.firewall_rules : can(regex("^[0-9]{1,5}(-[0-9]{1,5})?$", k.ports))
    ])
    error_message = "ports задаётся как \"25\" или \"137-139\"."
  }
}

variable "hot_plug" {
  type        = bool
  description = "Увеличивать vCPU и RAM без перезагрузки ВМ. Резервирует часть RAM; уменьшение значений всё равно перезагружает ВМ"
  default     = null
  nullable    = true
}

variable "live_resize" {
  type        = bool
  description = "Увеличивать размер дисков без перезагрузки ВМ (только блочное устройство). false — с перезагрузкой и увеличением раздела expand_part"
  default     = null
  nullable    = true
}

variable "is_protected" {
  type        = bool
  description = "Защита ВМ от удаления"
  default     = false
  nullable    = false
}

variable "extended_protection" {
  type        = bool
  description = "Запретить основные действия над ВМ"
  default     = false
  nullable    = false
}

variable "prevent_destroy" {
  type        = bool
  description = "Запрет удаление ресурса ВМ"
  default     = false
  nullable    = false
}
