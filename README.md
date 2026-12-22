## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9 |
| <a name="requirement_random"></a> [random](#requirement\_random) | = 3.6.3 |
| <a name="requirement_vmmanager6"></a> [vmmanager6](#requirement\_vmmanager6) | >= 1.0.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_random"></a> [random](#provider\_random) | = 3.6.3 |
| <a name="provider_vmmanager6"></a> [vmmanager6](#provider\_vmmanager6) | >= 1.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [random_password.vm_adm_password](https://registry.terraform.io/providers/hashicorp/random/3.6.3/docs/resources/password) | resource |
| [random_pet.vm_name](https://registry.terraform.io/providers/hashicorp/random/3.6.3/docs/resources/pet) | resource |
| [vmmanager6_vm_qemu.vm](https://registry.terraform.io/providers/Igrishunin/vmmanager6/latest/docs/resources/vm_qemu) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_account"></a> [account](#input\_account) | ID пользователя - владельца ВМ | `number` | `null` | no |
| <a name="input_anti_spoofing"></a> [anti\_spoofing](#input\_anti\_spoofing) | Защиты от IP/MAC-спуфинга на сетевом интерфейсе ВМ | `bool` | `true` | no |
| <a name="input_cluster"></a> [cluster](#input\_cluster) | ID кластера. Если не указано, то выбирается кластер по умолчанию | `number` | `null` | no |
| <a name="input_cores"></a> [cores](#input\_cores) | Количество vCPU. Если не указано, то используется 1 vCPU | `number` | `null` | no |
| <a name="input_cpu_mode"></a> [cpu\_mode](#input\_cpu\_mode) | Режим работы CPU. Допустимые значения: default, host-model, host-passthrough | `string` | `"default"` | no |
| <a name="input_custom_interfaces"></a> [custom\_interfaces](#input\_custom\_interfaces) | Сетевой интерфейс: несколько IP-адресов можно задать вручную (блоки ips с ip\_name), либо выделить из пула (блоки ips с ippool). Если не указано, то создаётся интерфейс по умолчанию без IP | <pre>list(object({<br/>    bridge   = string<br/>    ips = optional(list(object({<br/>      ip_name  = optional(string)<br/>      ippool   = optional(number)<br/>      ip_count = optional(number)<br/>    })))<br/>  }))</pre> | `[]` | no |
| <a name="input_desc"></a> [desc](#input\_desc) | Описание ВМ | `string` | `"Terraform based VM"` | no |
| <a name="input_disks"></a> [disks](#input\_disks) | Описание создаваемых дисков на ВМ. Хотя бы 1 диск должен быть указан, если не указан preset | <pre>list(object({<br/>    disk_id     = optional(number)<br/>    name        = optional(string)<br/>    size_mib    = optional(number)<br/>    boot_order  = optional(number)<br/>    bus         = optional(string)<br/>    expand_part = optional(string)<br/>    storage     = optional(number)<br/>    is_main     = optional(bool)<br/>  }))</pre> | `[]` | no |
| <a name="input_domain"></a> [domain](#input\_domain) | Доменное имя ВМ | `string` | `""` | no |
| <a name="input_efi_boot"></a> [efi\_boot](#input\_efi\_boot) | Режим загрузки ВМ: false - Legacy BIOS, true - UEFI | `bool` | `false` | no |
| <a name="input_extended_protection"></a> [extended\_protection](#input\_extended\_protection) | Запретить основные действия над ВМ | `bool` | `false` | no |
| <a name="input_firewall_rules"></a> [firewall\_rules](#input\_firewall\_rules) | Блокировка портов ВМ на файрволе узла. in — destination-порт, out — source-порт. ports: "25" или "137-139" | <pre>list(object({<br/>    direction = string<br/>    ports     = string<br/>    action    = optional(string, "drop")<br/>  }))</pre> | `[]` | no |
| <a name="input_gpu_passthrough_count"></a> [gpu\_passthrough\_count](#input\_gpu\_passthrough\_count) | Количество GPU, пробрасываемых в ВМ: 0 - проброс выключен (по умолчанию). Изменение значения приводит к пересозданию ВМ | `number` | `0` | no |
| <a name="input_hot_plug"></a> [hot\_plug](#input\_hot\_plug) | Увеличивать vCPU и RAM без перезагрузки ВМ. Резервирует часть RAM; уменьшение значений всё равно перезагружает ВМ | `bool` | `null` | no |
| <a name="input_is_protected"></a> [is\_protected](#input\_is\_protected) | Защита ВМ от удаления | `bool` | `false` | no |
| <a name="input_live_resize"></a> [live\_resize](#input\_live\_resize) | Увеличивать размер дисков без перезагрузки ВМ (только блочное устройство). false — с перезагрузкой и увеличением раздела expand\_part | `bool` | `null` | no |
| <a name="input_memory"></a> [memory](#input\_memory) | Количество RAM в Mb. Если не указано, то используется 512 Mb | `number` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Имя ВМ. Если не указано, то генерируется случайное название | `string` | `""` | no |
| <a name="input_node"></a> [node](#input\_node) | Узел развёртывания ВМ. Если не указано, то выбирается автоматически | `number` | `null` | no |
| <a name="input_org_domain"></a> [org\_domain](#input\_org\_domain) | Суффикс домена организации. Например: example.com. Не используется, если явно указан domain | `string` | `"example.com"` | no |
| <a name="input_os"></a> [os](#input\_os) | id Шаблона операционной системы | `number` | `1` | no |
| <a name="input_password"></a> [password](#input\_password) | Пароль Администратора ВМ. Если не указано, то генерируется случайный пароль | `string` | `""` | no |
| <a name="input_preset"></a> [preset](#input\_preset) | id конфигурации ВМ. Конфигурация переопределяет настройки cores/memory/cpu\_mode/disks/gpu\_passthrough\_count, заданные выше. Указывайте preset ТОЛЬКО если не задаёте cores/memory/cpu\_mode/disks/gpu\_passthrough\_count вручную. | `number` | `null` | no |
| <a name="input_prevent_destroy"></a> [prevent\_destroy](#input\_prevent\_destroy) | Запрет удаление ресурса ВМ | `bool` | `false` | no |
| <a name="input_random_password_length"></a> [random\_password\_length](#input\_random\_password\_length) | Длинна пароля Администратора ВМ | `number` | `16` | no |
| <a name="input_random_password_min_lower"></a> [random\_password\_min\_lower](#input\_random\_password\_min\_lower) | Минимальное количество символов в нижнем регистре в генерируемом пароле ВМ | `number` | `0` | no |
| <a name="input_random_password_min_numeric"></a> [random\_password\_min\_numeric](#input\_random\_password\_min\_numeric) | Минимальное количество цифр в генерируемом пароле ВМ | `number` | `0` | no |
| <a name="input_random_password_min_special"></a> [random\_password\_min\_special](#input\_random\_password\_min\_special) | Минимальное количество специальных символов в генерируемом пароле ВМ | `number` | `0` | no |
| <a name="input_random_password_min_upper"></a> [random\_password\_min\_upper](#input\_random\_password\_min\_upper) | Минимальное количество символов в верхнем регистре в генерируемом пароле ВМ | `number` | `0` | no |
| <a name="input_random_password_override_special"></a> [random\_password\_override\_special](#input\_random\_password\_override\_special) | Разрешённые специальные символы для генерации в пароле Администратора ВМ | `string` | `"!@#$%&*()-_=+[]{}<>:?"` | no |
| <a name="input_random_password_special"></a> [random\_password\_special](#input\_random\_password\_special) | Использовать специальные символы в пароле Администратора ВМ | `bool` | `true` | no |
| <a name="input_random_pet_length"></a> [random\_pet\_length](#input\_random\_pet\_length) | Количество слов в имени | `number` | `3` | no |
| <a name="input_random_pet_separator"></a> [random\_pet\_separator](#input\_random\_pet\_separator) | Разделитель между словами | `string` | `"-"` | no |
| <a name="input_recipes"></a> [recipes](#input\_recipes) | Скрипт, выполняемый при создании ВМ, и его параметры | <pre>list(object({<br/>    recipe = number<br/>    recipe_params = optional(list(object({<br/>      name  = optional(string)<br/>      value = optional(string)<br/>    })), [])<br/>  }))</pre> | `[]` | no |
| <a name="input_vxlan"></a> [vxlan](#input\_vxlan) | Подключение ВМ к сети VxLAN (можно использовать вместо или вместе с custom\_interfaces) | <pre>list(object({<br/>    id          = number<br/>    ipnet       = number<br/>    ipv4_number = optional(number, 1)<br/>  }))</pre> | `[]` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_account"></a> [account](#output\_account) | ID аккаунта Владельца ВМ |
| <a name="output_all"></a> [all](#output\_all) | Полный вывод информации о созданной ВМ |
| <a name="output_cluster"></a> [cluster](#output\_cluster) | ID кластера, в котором размещена ВМ |
| <a name="output_disks"></a> [disks](#output\_disks) | Список дисков ВМ |
| <a name="output_domain"></a> [domain](#output\_domain) | Имя домена ВМ |
| <a name="output_id"></a> [id](#output\_id) | ID созданной ВМ |
| <a name="output_ip_addresses"></a> [ip\_addresses](#output\_ip\_addresses) | Список IPv4-адресов ВМ |
| <a name="output_main_disk_id"></a> [main\_disk\_id](#output\_main\_disk\_id) | ID основного диска ВМ |
| <a name="output_node"></a> [node](#output\_node) | IP узла, на котором размещена ВМ |
| <a name="output_password"></a> [password](#output\_password) | Пароль Администратора созданной ВМ |