## Практическая работа 17. 
## Поддержка целостности файловых систем.

> Соответствие LPI101: (104.2 Maintain the integrity of filesystems)

---

### Цель работы
Изучить команды для мониторинга дискового пространства и управления файловыми системами ext4 и XFS в различных дистрибутивах Linux.

### Используемые виртуальные машины
- **VM1**: Debian (файловая система ext4)
- **VM2**: AlmaLinux (файловая система XFS)

> **Примечание:**
>
> В практической работе можно не использовать **VM1 Debian**, если в предыдущей практической работе вы создали раздел **/dev/sdb2** с типом файловой системы **ext4**
---

### 1. Работа с командой du (выполняется на обеих VM)

1.1 Определение размера домашнего каталога
**VM: Debian или AlmaLinux**

Вам необходимо узнать, сколько дискового пространства занимает ваш домашний каталог. Используйте команду du с ключом -sh для вывода итогового размера в удобочитаемом формате.

```sh
du -sh ~
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ du -sh ~
124M    /home/student
```

1.2 Анализ размеров подкаталогов в /var
**VM: Debian или AlmaLinux**

Администратору необходимо определить, какие подкаталоги в /var занимают больше всего места. Используйте команду du с ключами -h (человекочитаемый формат) и --max-depth=1 (глубина один уровень), затем отсортируйте результат по размеру.

```sh
sudo du -h --max-depth=1 /var | sort -h
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ sudo du -h --max-depth=1 /var | sort -h
4.0K    /var/local
8.0K    /var/opt
12K     /var/mail
16K     /var/backups
124K    /var/tmp
2.1M    /var/spool
15M     /var/cache
89M     /var/log
256M    /var/lib
362M    /var
```

1.3 Поиск больших файлов в системе
**VM: Debian или AlmaLinux**

Вам поступила жалоба на нехватку дискового пространства. Необходимо найти файлы размером более 100 МБ в каталоге /var/log. Используйте команду du совместно с awk для фильтрации.

```sh
sudo du -ah /var/log | awk '$1 ~ /[0-9]+M/ && $1+0 > 100 {print}'
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ sudo du -ah /var/log | awk '$1 ~ /[0-9]+M/ && $1+0 > 100 {print}'
156M    /var/log/journal/a3f2b1c4d5e6f7a8b9c0d1e2f3a4b5c6
156M    /var/log/journal
```

---

### 2. Работа с командой df (выполняется на обеих VM)

2.1 Просмотр использования дискового пространства
**VM: Debian или AlmaLinux**

Вам необходимо проверить общее состояние дискового пространства на сервере. Используйте команду df с ключом -h для вывода в удобочитаемом формате.

```sh
df -h
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ df -h
Filesystem      Size  Used Avail Use% Mounted on
udev            1.9G     0  1.9G   0% /dev
tmpfs           394M  1.1M  393M   1% /run
/dev/sda1        20G  4.2G   15G  23% /
tmpfs           2.0G     0  2.0G   0% /dev/shm
tmpfs           5.0M     0  5.0M   0% /run/lock
/dev/sda2        50G   18G   30G  38% /home
```

2.2 Просмотр информации о файловой системе с типом
**VM: Debian или AlmaLinux**

Администратору необходимо узнать типы используемых файловых систем. Используйте команду df с ключом -T для отображения типа файловой системы.

```sh
df -hT
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ df -hT
Filesystem     Type      Size  Used Avail Use% Mounted on
udev           devtmpfs  1.9G     0  1.9G   0% /dev
tmpfs          tmpfs     394M  1.1M  393M   1% /run
/dev/sda1      ext4       20G  4.2G   15G  23% /
tmpfs          tmpfs     2.0G     0  2.0G   0% /dev/shm
/dev/sda2      ext4       50G   18G   30G  38% /home
```

2.3 Просмотр использования inodes
**VM: Debian или AlmaLinux**

На сервере закончилось место, но df -h показывает наличие свободного пространства. Необходимо проверить использование inodes. Используйте команду df с ключом -i.

```sh
df -i
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ df -i
Filesystem      Inodes  IUsed   IFree IUse% Mounted on
udev            489878    390  489488    1% /dev
tmpfs           503214    672  502542    1% /run
/dev/sda1      1310720  98456 1212264    8% /
tmpfs           503214      1  503213    1% /dev/shm
/dev/sda2      3276800 145678 3131122    5% /home
```

---

### 3. Работа с командой tune2fs (выполняется на Debian)

3.1 Просмотр параметров файловой системы ext4
**VM: Debian**

Вам необходимо получить информацию о параметрах файловой системы ext4 на разделе /dev/sda1. Используйте команду tune2fs с ключом -l для вывода подробной информации.

```sh
sudo tune2fs -l /dev/sda1
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ sudo tune2fs -l /dev/sda1
tune2fs 1.47.0 (5-Feb-2023)
Filesystem volume name:   <none>
Last mounted on:          /
Filesystem UUID:          a1b2c3d4-e5f6-47a8-b9c0-d1e2f3a4b5c6
Filesystem magic number:  0xEF53
Filesystem revision #:    1 (dynamic)
Filesystem features:      has_journal ext_attr resize_inode dir_index filetype extent 64bit flex_bg sparse_super large_file huge_file dir_nlink extra_isize metadata_csum
Filesystem flags:         signed_directory_hash
Default mount options:    user_xattr acl
Filesystem state:         clean
Errors behavior:          Continue
Filesystem OS type:       Linux
Inode count:              1310720
Block count:              5242880
Reserved block count:     262144
Free blocks:              3932156
Free inodes:              1212264
First block:              0
Block size:               4096
...
```

3.2 Изменение интервала проверки файловой системы
**VM: Debian**

На сервере слишком часто происходит автоматическая проверка файловой системы при загрузке. Необходимо увеличить интервал между проверками до 180 дней. Используйте команду tune2fs с ключом -i.

**Внимание:** Для этого задания используйте тестовый раздел или выполняйте на незагрузочном разделе.

```sh
sudo tune2fs -i 180d /dev/sda2
sudo tune2fs -l /dev/sda2 | grep -i "check interval"
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ sudo tune2fs -i 180d /dev/sda2
tune2fs 1.47.0 (5-Feb-2023)
Setting interval between checks to 15552000 seconds
[student@debian ~]$ sudo tune2fs -l /dev/sda2 | grep -i "check interval"
Check interval:           15552000 (6 months)
```

3.3 Изменение зарезервированного пространства
**VM: Debian**

По умолчанию в ext4 зарезервировано 5% дискового пространства для root. На большом разделе данных это слишком много. Необходимо уменьшить зарезервированное пространство до 1%. Используйте команду tune2fs с ключом -m.

```sh
sudo tune2fs -m 1 /dev/sda2
sudo tune2fs -l /dev/sda2 | grep -i "reserved block"
```

Ожидаемый вывод терминала:

```sh
[student@debian ~]$ sudo tune2fs -m 1 /dev/sda2
tune2fs 1.47.0 (5-Feb-2023)
Setting reserved blocks percentage to 1% (131072 blocks)
[student@debian ~]$ sudo tune2fs -l /dev/sda2 | grep -i "reserved block"
Reserved block count:     131072
Reserved blocks uid:      0 (user root)
Reserved blocks gid:      0 (group root)
```

---

### 4. Работа с командой xfs_repair (выполняется на AlmaLinux)

### 4.1 Проверка файловой системы XFS в режиме "no modify"
**VM: AlmaLinux**

Перед выполнением восстановления файловой системы XFS необходимо провести предварительную проверку без внесения изменений. Используйте команду xfs_repair с ключом -n (no modify mode).

**Важно:** Файловая система должна быть размонтирована. Для демонстрации используем раздел /dev/sdb1 (если доступен).

```sh
sudo umount /dev/sdb1
sudo xfs_repair -n /dev/sdb1
```

Ожидаемый вывод терминала:

```sh
[student@almalinux ~]$ sudo umount /dev/sdb1
[student@almalinux ~]$ sudo xfs_repair -n /dev/sdb1
Phase 1 - find and verify superblock...
Phase 2 - using internal log
        - zero log...
        - scan filesystem freespace and inode maps...
        - found root inode chunk
Phase 3 - for each AG...
        - scan and clear agi unlinked lists...
        - process known inodes and perform inode discovery...
        - process newly discovered inodes...
Phase 4 - check for duplicate blocks...
        - setting up duplicate extent list...
        - check for inodes claiming duplicate blocks...
        - agno = 0
No modify flag set, skipping phase 5
Phase 6 - check inode connectivity...
        - resetting contents of realtime bitmap and summary inodes
        - traversing filesystem ...
        - traversal finished ...
        - moving disconnected inodes to lost+found ...
Phase 7 - verify and correct link counts...
No modify flag set, skipping filesystem flush and exiting.
```

4.2 Восстановление поврежденной файловой системы XFS
**VM: AlmaLinux**

После сбоя питания файловая система XFS может иметь ошибки. Необходимо выполнить восстановление. Используйте команду xfs_repair без дополнительных ключей для автоматического исправления ошибок.

**Важно:** Файловая система должна быть размонтирована.

```sh
sudo umount /dev/sdb1
sudo xfs_repair /dev/sdb1
sudo mount /dev/sdb1
```

Ожидаемый вывод терминала:

```sh
[student@almalinux ~]$ sudo umount /dev/sdb1
[student@almalinux ~]$ sudo xfs_repair /dev/sdb1
Phase 1 - find and verify superblock...
Phase 2 - using internal log
        - zero log...
        - scan filesystem freespace and inode maps...
        - found root inode chunk
Phase 3 - for each AG...
        - scan and clear agi unlinked lists...
        - process known inodes and perform inode discovery...
        - process newly discovered inodes...
Phase 4 - check for duplicate blocks...
        - setting up duplicate extent list...
        - check for inodes claiming duplicate blocks...
Phase 5 - rebuild AG headers and trees...
        - reset superblock...
Phase 6 - check inode connectivity...
        - resetting contents of realtime bitmap and summary inodes
        - traversing filesystem ...
        - traversal finished ...
        - moving disconnected inodes to lost+found ...
Phase 7 - verify and correct link counts...
done
[student@almalinux ~]$ sudo mount /dev/sdb1
```

4.3 Принудительная проверка с очисткой журнала
**VM: AlmaLinux**

После жесткой перезагрузки сервера файловая система XFS не монтируется из-за поврежденного журнала. Необходимо выполнить принудительную очистку журнала и проверку. Используйте команду xfs_repair с ключом -L для сброса журнала.

**Предупреждение:** Использование -L может привести к потере последних изменений. Применяйте только в крайнем случае.

```sh
sudo umount /dev/sdb1
sudo xfs_repair -L /dev/sdb1
```

Ожидаемый вывод терминала:

```sh
[student@almalinux ~]$ sudo umount /dev/sdb1
[student@almalinux ~]$ sudo xfs_repair -L /dev/sdb1
Phase 1 - find and verify superblock...
Phase 2 - using internal log
        - zero log...
ALERT: The filesystem has valuable metadata changes in a log which is being
destroyed because the -L option was used.
        - scan filesystem freespace and inode maps...
        - found root inode chunk
Phase 3 - for each AG...
        - scan and clear agi unlinked lists...
        - process known inodes and perform inode discovery...
        - process newly discovered inodes...
Phase 4 - check for duplicate blocks...
        - setting up duplicate extent list...
        - check for inodes claiming duplicate blocks...
Phase 5 - rebuild AG headers and trees...
        - reset superblock...
Phase 6 - check inode connectivity...
        - resetting contents of realtime bitmap and summary inodes
        - traversing filesystem ...
        - traversal finished ...
        - moving disconnected inodes to lost+found ...
Phase 7 - verify and correct link counts...
done
```

---

### Практическое задание для самостоятельной работы

#### Задание 1: Мониторинг дискового пространства (обе VM)
1. Создайте скрипт, который будет проверять использование дискового пространства корневого раздела
2. Если использование превышает 80%, скрипт должен вывести предупреждение
3. Скрипт должен также показать топ-5 самых больших каталогов в /var

#### Задание 2: Оптимизация файловой системы ext4 (Debian)
1. Проверьте текущие параметры резервирования для всех ext4 разделов
2. Создайте отчет с рекомендациями по оптимизации

#### Задание 3: Плановая проверка XFS (AlmaLinux)
1. Проведите проверку файловой системы XFS в режиме "no modify"
2. Задокументируйте найденные проблемы (если есть)
3. При необходимости выполните восстановление

---

### Решения практических заданий (пример)

#### Решение задания 1: Мониторинг дискового пространства
Ниже приведён пример скрипта, который проверяет использование корневого раздела и выводит топ-5 самых больших каталогов в `/var`.

```bash
#!/bin/bash
THRESH=80
USE=$(df / --output=pcent | tail -1 | tr -dc '0-9')
if [ "$USE" -ge "$THRESH" ]; then
        echo "WARNING: root filesystem usage is ${USE}% (threshold ${THRESH}%)"
else
        echo "OK: root usage ${USE}%"
fi

echo
echo "Top 5 largest directories in /var:"
sudo du -h --max-depth=1 /var 2>/dev/null | sort -hr | head -n5

exit 0
```

Пример запуска:

```sh
$ ./check_disk.sh
WARNING: root filesystem usage is 87% (threshold 80%)

Top 5 largest directories in /var:
89M    /var/log
15M    /var/cache
2.1M   /var/spool
124K   /var/tmp
16K    /var/backups
```

#### Решение задания 2: Оптимизация файловой системы ext4 (Debian)
Ниже — пример команд и небольшого скрипта, который собирает текущие параметры зарезервированного пространства для всех ext4-разделов и выдаёт рекомендацию.

```bash
# собрать список устройств с типом ext4
for dev in $(lsblk -rn -o NAME,FSTYPE | awk '$2=="ext4"{print "/dev/"$1}'); do
        echo "Device: $dev"
        sudo tune2fs -l "$dev" | awk -F: '/Reserved block count|Block count|Filesystem volume name|Check interval/ {print $0}'
        # расчет процента зарезервированных блоков
        reserved=$(sudo tune2fs -l "$dev" | awk -F: '/Reserved block count/{gsub(" ","",$2); print $2}')
        blocks=$(sudo tune2fs -l "$dev" | awk -F: '/Block count/{gsub(" ","",$2); print $2}')
        if [ -n "$reserved" ] && [ -n "$blocks" ] && [ "$blocks" -gt 0 ]; then
                perc=$((reserved*100/blocks))
                echo "Reserved percent approx: ${perc}%"
                if [ "$perc" -gt 1 ]; then
                        echo "Recommendation: consider reducing reserved blocks to 1%: sudo tune2fs -m 1 $dev"
                fi
        fi
        echo
done
```

Рекомендации:
- Для больших томов уменьшите зарезервированный процент до 1%: `sudo tune2fs -m 1 /dev/sdXN`.
- Для изменения интервала проверки: `sudo tune2fs -i 180d /dev/sdXN`.
- Всегда выполняйте операции на ненагруженных или тестовых разделах и имейте бэкап.

#### Решение задания 3: Плановая проверка XFS (AlmaLinux)
Пример последовательности команд и сбора отчёта для проверки и восстановления XFS:

```bash
# 1) Размонтировать файловую систему
sudo umount /dev/sdb1 || { echo "/dev/sdb1 busy or not mounted"; }

# 2) Проверка в режиме no-modify
sudo xfs_repair -n /dev/sdb1 2>&1 | tee /tmp/xfs_check_$(date +%F_%T).log

# 3) Если найдены ошибки и требуется исправление
sudo xfs_repair /dev/sdb1 2>&1 | tee -a /tmp/xfs_check_$(date +%F_%T).log

# 4) Если журнал повреждён и обычный ремонт не помогает, использовать -L (крайняя мера)
# sudo xfs_repair -L /dev/sdb1

# 5) Смонтировать и проверить содержимое (каталог /mnt/data должен быть предварительно создан)
sudo mount /dev/sdb1 /mnt/data
ls -la /mnt/data | head
```

Замечания:
- Всегда делайте резервную копию важных данных перед применением `xfs_repair -L`, так как опция сбрасывает журнал и может привести к потере недавних изменений.
- Результат `xfs_repair -n` сохраните в лог для последующего анализа.

---

### Контрольные вопросы

1. В чем разница между командами `du` и `df`? Когда следует использовать каждую из них?
2. Почему файловая система может быть заполнена, даже если `df -h` показывает наличие свободного места?
3. Какие параметры файловой системы ext4 можно изменить с помощью `tune2fs` без размонтирования?
4. Почему перед использованием `xfs_repair` необходимо размонтировать файловую систему?
5. В каких случаях оправдано использование ключа `-L` с командой `xfs_repair`?
6. Какой процент дискового пространства зарезервирован в ext4 по умолчанию и для чего?
7. Как проверить, когда последний раз проводилась автоматическая проверка файловой системы ext4?

---

### Полезные команды для справки

```sh
# Просмотр всех смонтированных файловых систем
mount | column -t

# Проверка типа файловой системы
lsblk -f

# Просмотр информации о блочных устройствах
blkid

# Проверка SMART статуса дисков
sudo smartctl -a /dev/sda
```

---

### Заключение

В данной практической работе вы изучили:
- Команды для мониторинга дискового пространства (`du`, `df`)
- Управление параметрами файловой системы ext4 (`tune2fs`)
- Восстановление файловой системы XFS (`xfs_repair`)
- Различия в работе с разными файловыми системами

---

### Вопросы для самопроверки

1. Какой командой можно запустить `e2fsck` на **/dev/sdc1** в неинтерактивном режиме с автоматическим исправлением большинства ошибок?
    <details>
    <summary>Вариант ответа</summary>

    Параметром для автоматического исправления большинства ошибок является `-p`. Поэтому ответ следующий:
    ```sh
    e2fsck -p /dev/sdc1
    ```
    
    </details>
<br> 
   


2. Предположим, что диск **/dev/sdb1** является файловой системой **ext2**. Как преобразовать ее в **ext3**, сбросив при этом счетчик монтирования и изменив метку на **UserData**?
    <details>
    <summary>Вариант ответа</summary>

    Помните, что преобразование файловой системы **ext2** в **ext3** сводится к добавлению журнала, что можно сделать с помощью параметра `-j`. Чтобы сбросить счетчик монтирования, используйте параметр `-C 0`. Чтобы изменить метку используйте параметр `-L UserData`. Правильный ответ:
    
    ```sh
    tune2fs -j -C 0 -L UserData /dev/sdb1
    ```
    
    </details>
<br> 
   

3. Как проверить наличие ошибок в файловой системе XFS, не исправляя найденные повреждения?
    <details>
    <summary>Вариант ответа</summary>

    Используйте параметр `-n`, как в `xfs -n`, после которого указывается соответствующее устройство.
    
    </details>
<br> 
   



4. Предположим, что у вас есть файловая система ext4 на **/dev/sda2** со следующими параметрами, полученными с помощью `tune2fs`:

```console
Mount count:                8
Maximum mount count:       -1
```

Максимальное количество монтирований: -1

Что произойдет при следующей загрузке, если будет выполнена команда `tune2fs -c 9 /dev/sda1`?

<details>
<summary>Вариант ответа</summary>

Команда установит максимальное число монтирований для файловой системы равным 9. Поскольку в настоящее время число монтирований равно 8, при следующей загрузке системы будет произведена проверка файловой системы.
    
</details>
<br> 
   

5. Рассмотрим следующий вывод программы `du -h`:
```sh
$ du -h
216K ./somedir/anotherdir
224K ./somedir
232K .
```
Сколько места занимают только файлы в текущем каталоге? Как можно переписать команду, чтобы показать эту информацию более наглядно?

<details>
<summary>Вариант ответа</summary>

Из общего количества используемых 232К, 224К занято подкаталогом **somedir** и его подкаталогами.
Таким образом, исключая их, мы имеем 8К, занятых файлами в текущем каталоге. Более наглядно эту информацию можно показать с помощью параметра `-S`, который разделит каталоги при подсчете.
    
</details>
<br> 

6. Что произойдет с файловой системой ext2 **/dev/sdb1** при выполнении следующей команды?
   
```sh
tune2fs -j /dev/sdb1 -J device=/dev/sdc1 -i 30d
```
 <details>
    <summary>Вариант ответа</summary>

В файловую систему **/dev/sdb1** будет добавлен журнал, преобразующий ее в формат ext3. Журнал будет храниться на устройстве **/dev/sdc1**, а файловая система будет проверяться каждые 30 дней.
    
</details>
<br> 
   
7.  В чем разница между параметрами `-T` и `-t` для `df`?
    <details>
    <summary>Вариант ответа</summary>

    Параметр `-T` включает в вывод `df` тип каждой файловой системы. Параметр `-t` является фильтром и на выходе будут показаны только файловые системы заданного типа, исключая все остальные.
    
    </details>
<br> 
