## Практическая работа 22. 
## Идентификация и настройка оборудования.

> Соответствие LPI101: (101.1 Determine and configure hardware settings)


---

### Цель работы
Изучить методы идентификации и настройки аппаратного обеспечения: использовать `lspci`, `lsusb`, `lsmod` и `modprobe` для определения устройств и соответствующих модулей ядра, определять MAC-адреса и диагностировать проблемы с драйверами и параметрами устройств.

---

### Практические задания

---

### 1. Работа с командой lspci

1.1 Просмотр списка всех PCI-устройств
Вам необходимо получить список всех PCI-устройств в системе для инвентаризации оборудования. Используйте команду lspci.

```sh
lspci
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lspci
00:00.0 Host bridge: Intel Corporation 440BX/ZX/DX - 82443BX/ZX/DX Host bridge (rev 01)
00:01.0 PCI bridge: Intel Corporation 440BX/ZX/DX - 82443BX/ZX/DX AGP bridge (rev 01)
00:07.0 ISA bridge: Intel Corporation 82371AB/EB/MB PIIX4 ISA (rev 08)
00:07.1 IDE interface: Intel Corporation 82371AB/EB/MB PIIX4 IDE (rev 01)
00:07.3 Bridge: Intel Corporation 82371AB/EB/MB PIIX4 ACPI (rev 08)
00:0f.0 VGA compatible controller: VMware SVGA II Adapter
00:11.0 PCI bridge: VMware PCI bridge (rev 02)
03:00.0 Ethernet controller: VMware VMXNET3 Ethernet Controller (rev 01)
```

1.2 Получение подробной информации о сетевой карте
После жалоб пользователей на проблемы с сетью, вам необходимо проверить, какой сетевой адаптер установлен в системе. Используйте grep для фильтрации вывода lspci.

```sh
lspci | grep -i ethernet
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lspci | grep -i ethernet
03:00.0 Ethernet controller: VMware VMXNET3 Ethernet Controller (rev 01)
```

1.3 Детальная информация об устройстве с указанием драйвера
Вам нужно узнать, какой драйвер используется для сетевой карты VMXNET3. Используйте команду lspci с ключами -v и -s для указания конкретного устройства.

```sh
lspci -v -s 03:00.0
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lspci -v -s 03:00.0
03:00.0 Ethernet controller: VMware VMXNET3 Ethernet Controller (rev 01)
	Subsystem: VMware VMXNET3 Ethernet Controller
	Flags: bus master, fast devsel, latency 0, IRQ 19
	Memory at fd5c0000 (64-bit, non-prefetchable) [size=4K]
	Memory at fd5c1000 (64-bit, non-prefetchable) [size=4K]
	Memory at fd5c2000 (64-bit, non-prefetchable) [size=8K]
	Expansion ROM at fd400000 [disabled] [size=1M]
	Capabilities: [68] MSI-X: Enable+ Count=25 Masked-
	Capabilities: [50] MSI: Enable- Count=1/1 Maskable- 64bit+
	Kernel driver in use: vmxnet3
	Kernel modules: vmxnet3
```

---

### 2. Работа с командой lsmod

2.1 Просмотр загруженных модулей ядра
Вам необходимо проверить, какие модули ядра загружены в системе для аудита безопасности. Используйте команду lsmod.

```sh
lsmod
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lsmod
Module                  Size  Used by
vmxnet3                65536  0
nft_fib_inet           16384  1
nft_fib_ipv4           16384  1 nft_fib_inet
nft_fib_ipv6           16384  1 nft_fib_inet
nft_fib                16384  3 nft_fib_ipv6,nft_fib_ipv4,nft_fib_inet
nft_reject_inet        16384  5
nf_reject_ipv4         16384  1 nft_reject_inet
nf_reject_ipv6         20480  1 nft_reject_inet
...
```

2.2 Проверка загрузки драйвера сетевой карты
После установки системы на виртуальную машину VMware вам нужно убедиться, что драйвер vmxnet3 загружен. Используйте grep для фильтрации вывода lsmod.

```sh
lsmod | grep vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lsmod | grep vmxnet3
vmxnet3                65536  0
```

2.3 Подсчет количества загруженных модулей
Для отчета о состоянии системы вам нужно узнать общее количество загруженных модулей ядра.

```sh
lsmod | wc -l
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lsmod | wc -l
87
```

---

### 3. Работа с командой modinfo

3.1 Получение информации о модуле vmxnet3
Перед настройкой сетевого адаптера вам необходимо получить подробную информацию о драйвере vmxnet3, включая его версию и параметры. Используйте команду modinfo.

```sh
modinfo vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ modinfo vmxnet3
filename:       /lib/modules/5.14.0-611.13.1.el9_7.x86_64/kernel/drivers/net/vmxnet3/vmxnet3.ko.xz
version:        1.7.0.0-k
license:        GPL v2
description:    VMware vmxnet3 virtual NIC driver
author:         VMware, Inc.
rhelversion:    9.7
srcversion:     8F9E4A8B3C5D2F1A9B7E6C4
alias:          pci:v000015ADd000007B0sv*sd*bc*sc*i*
depends:        
retpoline:      Y
intree:         Y
name:           vmxnet3
vermagic:       5.14.0-611.13.1.el9_7.x86_64 SMP preempt mod_unload modversions
sig_id:         PKCS#7
...
```

3.2 Просмотр параметров модуля
Вам нужно узнать, какие параметры можно передать модулю при загрузке для тонкой настройки. Используйте modinfo с ключом -p.

```sh
modinfo -p vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ modinfo -p vmxnet3
```

3.3 Проверка зависимостей модуля
Перед обновлением драйвера вам необходимо проверить, от каких других модулей зависит целевой модуль. Используйте modinfo для модуля nf_conntrack.

```sh
modinfo -F depends nf_conntrack
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ modinfo -F depends nf_conntrack
nf_defrag_ipv6,nf_defrag_ipv4,libcrc32c
```

---

### 4. Работа с командой modprobe

4.1 Загрузка модуля ядра
После компиляции нового модуля вам необходимо загрузить его в работающее ядро. Используйте команду modprobe для загрузки модуля dummy (виртуальный сетевой интерфейс).

```sh
sudo modprobe dummy
lsmod | grep dummy
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo modprobe dummy
[student@lab ~]$ lsmod | grep dummy
dummy                  16384  0
```

4.2 Выгрузка модуля ядра
После тестирования виртуального сетевого интерфейса вам нужно выгрузить модуль dummy из ядра. Используйте modprobe с ключом -r.

```sh
sudo modprobe -r dummy
lsmod | grep dummy
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo modprobe -r dummy
[student@lab ~]$ lsmod | grep dummy
[student@lab ~]$
```

4.3 Имитация загрузки модуля (dry-run)
Перед загрузкой модуля в production-системе вам нужно проверить, какие зависимости будут загружены. Используйте modprobe с ключами -n и -v для имитации.

```sh
sudo modprobe -n -v vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo modprobe -n -v vmxnet3
insmod /lib/modules/5.14.0-611.13.1.el9_7.x86_64/kernel/drivers/net/vmxnet3/vmxnet3.ko.xz
```

---

### 5. Работа с файловой системой /proc

5.1 Просмотр информации о процессоре
Вам необходимо узнать модель процессора и количество ядер для планирования нагрузки. Используйте файл /proc/cpuinfo.

```sh
cat /proc/cpuinfo | grep "model name" | head -1
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/cpuinfo | grep "model name" | head -1
model name	: Intel(R) Xeon(R) CPU E5-2680 v4 @ 2.40GHz
```

5.2 Проверка использования памяти
После жалоб на медленную работу системы вам нужно проверить состояние оперативной памяти. Используйте файл /proc/meminfo.

```sh
cat /proc/meminfo | head -5
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/meminfo | head -5
MemTotal:        3880416 kB
MemFree:         2156832 kB
MemAvailable:    3145728 kB
Buffers:          128256 kB
Cached:          1024512 kB
```

5.3 Просмотр версии ядра через /proc
Вам нужно проверить версию ядра и параметры компиляции альтернативным способом. Используйте файл /proc/version.

```sh
cat /proc/version
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/version
Linux version 5.14.0-611.13.1.el9_7.x86_64 (mockbuild@x86-64-01.build.eng.rdu2.redhat.com) (gcc (GCC) 11.5.0 20240719 (Red Hat 11.5.0-2), GNU ld version 2.35.2-54.el9) #1 SMP PREEMPT_DYNAMIC Thu Dec 11 04:57:59 EST 2025
```

---

### 6. Диагностика сетевого адаптера через /proc

6.1 Просмотр статистики сетевых интерфейсов
При диагностике проблем с сетью вам нужно проверить статистику передачи данных по сетевым интерфейсам. Используйте файл /proc/net/dev.

```sh
cat /proc/net/dev
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/net/dev
Inter-|   Receive                                                |  Transmit
 face |bytes    packets errs drop fifo frame compressed multicast|bytes    packets errs drop fifo colls carrier compressed
    lo:  245632    2816    0    0    0     0          0         0   245632    2816    0    0    0     0       0          0
 ens33: 8456320   12456    0    0    0     0          0       128  1234567    8945    0    0    0     0       0          0
```

6.2 Проверка прерываний (IRQ)
После установки новой сетевой карты VMXNET3 вам нужно убедиться, что устройство правильно получило прерывание. Используйте файл /proc/interrupts.

```sh
cat /proc/interrupts | grep vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/interrupts | grep vmxnet3
 19:      45678          0          0          0   PCI-MSI 32768-edge      vmxnet3-ens33-rxtx-0
 20:      23456          0          0          0   PCI-MSI 32769-edge      vmxnet3-ens33-rxtx-1
 21:      12345          0          0          0   PCI-MSI 32770-edge      vmxnet3-ens33-event
```

6.3 Просмотр параметров загрузки ядра
Вам необходимо проверить, с какими параметрами было загружено ядро для диагностики проблем загрузки. Используйте файл /proc/cmdline.

```sh
cat /proc/cmdline
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/cmdline
BOOT_IMAGE=(hd0,msdos1)/vmlinuz-5.14.0-611.13.1.el9_7.x86_64 root=/dev/mapper/rhel-root ro crashkernel=1G-4G:192M,4G-64G:256M,64G-:512M resume=/dev/mapper/rhel-swap rd.lvm.lv=rhel/root rd.lvm.lv=rhel/swap rhgb quiet
```

---

### 7. Комплексная диагностика сетевого адаптера VMXNET3

7.1 Полная диагностика драйвера vmxnet3
Пользователи жалуются на периодические разрывы сетевого соединения. Вам необходимо провести комплексную проверку сетевого адаптера VMXNET3.

**Шаг 1:** Проверьте, что устройство обнаружено системой.

```sh
lspci | grep -i vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lspci | grep -i vmxnet3
03:00.0 Ethernet controller: VMware VMXNET3 Ethernet Controller (rev 01)
```

**Шаг 2:** Убедитесь, что модуль драйвера загружен.

```sh
lsmod | grep vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ lsmod | grep vmxnet3
vmxnet3                65536  0
```

**Шаг 3:** Проверьте версию и информацию о драйвере.

```sh
modinfo vmxnet3 | grep -E "^(version|description|filename)"
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ modinfo vmxnet3 | grep -E "^(version|description|filename)"
filename:       /lib/modules/5.14.0-611.13.1.el9_7.x86_64/kernel/drivers/net/vmxnet3/vmxnet3.ko.xz
version:        1.7.0.0-k
description:    VMware vmxnet3 virtual NIC driver
```

7.2 Проверка работы модуля через /sys
После перезагрузки драйвера вам нужно проверить параметры работы сетевого адаптера через sysfs.

```sh
ls /sys/class/net/
cat /sys/class/net/ens33/carrier
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ ls /sys/class/net/
ens33  lo
[student@lab ~]$ cat /sys/class/net/ens33/carrier
1
```

7.3 Мониторинг ошибок сетевого интерфейса
Вам нужно проверить наличие ошибок передачи данных для интерфейса, использующего драйвер vmxnet3.

```sh
cat /proc/net/dev | grep ens33
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/net/dev | grep ens33
 ens33: 8456320   12456    0    0    0     0          0       128  1234567    8945    0    0    0     0       0          0
```

---

### 8. Работа с параметрами модулей

8.1 Просмотр параметров загруженного модуля
Вам необходимо проверить, с какими параметрами был загружен модуль. Используйте директорию /sys/module.

```sh
ls /sys/module/vmxnet3/parameters/
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ ls /sys/module/vmxnet3/parameters/
[student@lab ~]$
```

8.2 Проверка информации о модуле в /proc/modules
Вам нужно получить информацию о размере и использовании модуля vmxnet3 из /proc/modules.

```sh
cat /proc/modules | grep vmxnet3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cat /proc/modules | grep vmxnet3
vmxnet3 65536 0 - Live 0xffffffffc0a2e000
```

---

## Контрольные вопросы

1. Какая команда используется для просмотра всех PCI-устройств в системе?
2. В чём разница между командами `lsmod` и `modinfo`?
3. Чем отличается `modprobe` от `insmod` при загрузке модулей ядра?
4. Где в файловой системе /proc можно найти информацию о прерываниях (IRQ)?
5. Как проверить, загружен ли драйвер для конкретного PCI-устройства?
6. Какой файл в /proc содержит информацию об использовании оперативной памяти?
7. Как безопасно выгрузить модуль ядра вместе с его зависимостями?

---

## Практическое задание для самостоятельной работы

1. Найдите в вашей системе все сетевые устройства с помощью `lspci`.
2. Определите, какой драйвер используется для каждого сетевого устройства.
3. Проверьте, загружены ли соответствующие модули ядра.
4. Получите подробную информацию о версии драйвера с помощью `modinfo`.
5. Проверьте статистику сетевых интерфейсов через /proc/net/dev и убедитесь в отсутствии ошибок передачи данных.

---

## Заключение

В данной практической работе вы изучили основные инструменты для работы с аппаратным обеспечением и модулями ядра Linux:

- **lspci** - для обнаружения и диагностики PCI-устройств
- **lsmod** - для просмотра загруженных модулей ядра
- **modprobe** - для управления загрузкой и выгрузкой модулей
- **modinfo** - для получения информации о модулях
- **Файловая система /proc** - для доступа к информации о работающей системе

Эти инструменты являются основой при диагностике проблем с оборудованием, управлении драйверами и мониторинге системы.

---
### Вопросы для самопроверки

1. Предположим, что после добавления в систему второго SATA-диска операционная система не может загрузиться. Зная, что все детали не неисправны, какова может быть возможная причина этой ошибки?
   
    <details>
    <summary>Вариант ответа</summary>
    Порядок загрузочных устройств должен быть настроен в утилите настройки BIOS, иначе BIOS может не сможет запустить загрузчик.
    </details>
<br>


1. Предположим, вы хотите убедиться в том, что внешняя видеокарта, подключенная к шине PCI вашего недавно приобретенного настольного компьютера, действительно является той, которая рекламируется, но вскрытие корпуса компьютера приведет к потере гарантии. Какая команда может быть использована для перечисления сведений о видеокарте, как они были обнаружены операционной системой?
    <details>
    <summary>Вариант ответа</summary>
    Команда `lspci` выводит подробную информацию обо всех устройствах, подключенных в данный момент к шине PCI-шине.
    </details>
<br>   

1. Системный администратор хочет попробовать различные параметры для модуля ядра bluetooth без перезагрузки системы. Однако любая попытка выгрузить модуль с помощью `modprobe -r bluetooth` приводит к следующей ошибке:

    ```console
    modprobe: FATAL: Module bluetooth is in use
    ```
    Какова возможная причина этой ошибки?

    <details>
    <summary>Вариант ответа</summary>
    Модуль bluetooth используется запущенным процессом.
    </details>
<br>   
