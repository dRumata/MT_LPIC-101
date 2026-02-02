## Практическая работа 9. 
## Потоки, пайпы и перенаправление.

> Соответствие LPI101: (103.4 Use streams, pipes and redirects)

---
### Цель работы
Изучить механизмы перенаправления ввода-вывода и использования конвейеров (pipes) для эффективной работы с данными в Linux.

---

### Теоретическая справка

В Linux существует три стандартных потока:
- **stdin (0)** - стандартный поток ввода
- **stdout (1)** - стандартный поток вывода
- **stderr (2)** - стандартный поток ошибок

Операторы перенаправления:
- **|** (pipe) - передает вывод одной команды на вход другой
- **>** - перенаправляет вывод в файл (перезаписывает)
- **>>** - перенаправляет вывод в файл (добавляет в конец)
- **<** - перенаправляет содержимое файла на вход команды
- **<<** - here-document, позволяет передать многострочный текст

---

### Практические задания

---

### 1. Использование конвейера (pipe |)

1.1 Поиск запущенных процессов
Вам необходимо найти все процессы, связанные с sshd. Используйте команду ps для получения списка процессов и передайте результат через конвейер команде grep для фильтрации.

```sh
ps aux | grep sshd
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ps aux | grep sshd
root        1234  0.0  0.1  12345  6789 ?        Ss   10:00   0:00 sshd: /usr/sbin/sshd -D
root        5678  0.0  0.2  13456  7890 ?        Ss   10:30   0:00 sshd: student [priv]
student     5679  0.0  0.1  13456  5432 ?        S    10:30   0:00 sshd: student@pts/0
student     6543  0.0  0.0   6789   890 pts/0    S+   11:00   0:00 grep --color=auto sshd
```

1.2 Подсчет количества файлов в каталоге
Посчитайте количество файлов в каталоге /etc, используя конвейер команд ls, wc и опцию -l для подсчета строк.

```sh
ls /etc | wc -l
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ls /etc | wc -l
243
```

1.3 Поиск и сортировка крупнейших файлов
Найдите 10 самых больших файлов в каталоге /var/log. Используйте цепочку команд с несколькими конвейерами.

```sh
du -h /var/log/* 2>/dev/null | sort -rh | head -10
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ du -h /var/log/* 2>/dev/null | sort -rh | head -10
156M    /var/log/journal
45M     /var/log/audit/audit.log
12M     /var/log/messages
8.5M    /var/log/dnf.log
3.2M    /var/log/secure
1.8M    /var/log/boot.log
892K    /var/log/cron
456K    /var/log/maillog
234K    /var/log/firewalld
128K    /var/log/tuned/tuned.log
```

---

### 2. Перенаправление вывода в файл (>)

2.1 Сохранение списка пользователей в файл
Создайте файл со списком всех пользователей системы. Используйте перенаправление вывода команды cut в файл users.txt.

```sh
cut -d: -f1 /etc/passwd > users.txt
cat users.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cut -d: -f1 /etc/passwd > users.txt
[student@lab ~]$ cat users.txt
root
bin
daemon
adm
lp
sync
shutdown
halt
mail
operator
student
```

2.2 Сохранение информации о системе в файл
Сохраните информацию о ядре системы в файл system_info.txt, перезаписав его содержимое.

```sh
uname -a > system_info.txt
cat system_info.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ uname -a > system_info.txt
[student@lab ~]$ cat system_info.txt
Linux lab.local 5.14.0-611.13.1.el9_7.x86_64 #1 SMP PREEMPT_DYNAMIC Thu Dec 11 04:57:59 EST 2025 x86_64 x86_64 x86_64 GNU/Linux
```

2.3 Сохранение списка установленных пакетов
Сохраните список всех установленных пакетов в файл installed_packages.txt.

```sh
rpm -qa > installed_packages.txt
head -5 installed_packages.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ rpm -qa > installed_packages.txt
[student@lab ~]$ head -5 installed_packages.txt
bash-5.1.8-9.el9.x86_64
systemd-252-46.el9.x86_64
glibc-2.34-125.el9.x86_64
kernel-5.14.0-611.13.1.el9_7.x86_64
vim-enhanced-8.2.2637-20.el9.x86_64
```

---

### 3. Добавление данных в конец файла (>>)

3.1 Добавление информации в лог-файл
Добавьте текущую дату и время в файл system_info.txt, не удаляя существующее содержимое.

```sh
date >> system_info.txt
cat system_info.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ date >> system_info.txt
[student@lab ~]$ cat system_info.txt
Linux lab.local 5.14.0-611.13.1.el9_7.x86_64 #1 SMP PREEMPT_DYNAMIC Thu Dec 11 04:57:59 EST 2025 x86_64 x86_64 x86_64 GNU/Linux
Mon Feb  2 14:30:25 UTC 2026
```

3.2 Создание файла с информацией о дисковом пространстве
Создайте отчет о состоянии системы, добавляя информацию построчно в файл system_report.txt.

```sh
echo "=== System Report ===" > system_report.txt
echo "Date: $(date)" >> system_report.txt
echo "Hostname: $(hostname)" >> system_report.txt
df -h / >> system_report.txt
cat system_report.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ echo "=== System Report ===" > system_report.txt
[student@lab ~]$ echo "Date: $(date)" >> system_report.txt
[student@lab ~]$ echo "Hostname: $(hostname)" >> system_report.txt
[student@lab ~]$ df -h / >> system_report.txt
[student@lab ~]$ cat system_report.txt
=== System Report ===
Date: Mon Feb  2 14:35:10 UTC 2026
Hostname: lab.local
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        20G  5.2G   14G  28% /
```

3.3 Ведение журнала действий администратора
Создайте простой журнал действий, добавляя записи о выполненных командах.

```sh
echo "$(date): System check started" >> admin_log.txt
echo "$(date): Checked disk space" >> admin_log.txt
echo "$(date): System check completed" >> admin_log.txt
cat admin_log.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ echo "$(date): System check started" >> admin_log.txt
[student@lab ~]$ echo "$(date): Checked disk space" >> admin_log.txt
[student@lab ~]$ echo "$(date): System check completed" >> admin_log.txt
[student@lab ~]$ cat admin_log.txt
Mon Feb  2 14:40:15 UTC 2026: System check started
Mon Feb  2 14:40:18 UTC 2026: Checked disk space
Mon Feb  2 14:40:22 UTC 2026: System check completed
```

---

### 4. Перенаправление ввода из файла (<)

4.1 Сортировка списка пользователей
Отсортируйте список пользователей из файла users.txt, используя перенаправление ввода.

```sh
sort < users.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sort < users.txt
adm
bin
daemon
halt
lp
mail
operator
root
shutdown
student
sync
```

4.2 Подсчет строк в файле
Подсчитайте количество пользователей в системе, используя файл users.txt как источник данных.

```sh
wc -l < users.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ wc -l < users.txt
11
```

4.3 Поиск конкретного пользователя в файле
Найдите пользователя student в файле users.txt, используя перенаправление ввода и grep.

```sh
grep student < users.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ grep student < users.txt
student
```

---

### 5. Использование here-document (<<)

5.1 Создание конфигурационного файла
Создайте простой конфигурационный файл с несколькими параметрами, используя here-document.

```sh
cat > config.conf << EOF
# Server Configuration
SERVER_NAME=lab.local
SERVER_PORT=8080
LOG_LEVEL=info
MAX_CONNECTIONS=100
EOF
cat config.conf
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cat > config.conf << EOF
> # Server Configuration
> SERVER_NAME=lab.local
> SERVER_PORT=8080
> LOG_LEVEL=info
> MAX_CONNECTIONS=100
> EOF
[student@lab ~]$ cat config.conf
# Server Configuration
SERVER_NAME=lab.local
SERVER_PORT=8080
LOG_LEVEL=info
MAX_CONNECTIONS=100
```

5.2 Создание скрипта резервного копирования
Создайте простой bash-скрипт для резервного копирования, используя here-document.

```sh
cat > backup.sh << 'EOF'
#!/bin/bash
# Backup script
BACKUP_DIR=/tmp/backup
DATE=$(date +%Y%m%d)
echo "Starting backup at $(date)"
mkdir -p $BACKUP_DIR
tar -czf $BACKUP_DIR/backup_$DATE.tar.gz /etc/hosts
echo "Backup completed at $(date)"
EOF
cat backup.sh
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cat > backup.sh << 'EOF'
> #!/bin/bash
> # Backup script
> BACKUP_DIR=/tmp/backup
> DATE=$(date +%Y%m%d)
> echo "Starting backup at $(date)"
> mkdir -p $BACKUP_DIR
> tar -czf $BACKUP_DIR/backup_$DATE.tar.gz /etc/hosts
> echo "Backup completed at $(date)"
> EOF
[student@lab ~]$ cat backup.sh
#!/bin/bash
# Backup script
BACKUP_DIR=/tmp/backup
DATE=$(date +%Y%m%d)
echo "Starting backup at $(date)"
mkdir -p $BACKUP_DIR
tar -czf $BACKUP_DIR/backup_$DATE.tar.gz /etc/hosts
echo "Backup completed at $(date)"
```

5.3 Отправка многострочного сообщения в файл
Создайте файл с многострочным описанием сервера, используя here-document.

```sh
cat >> system_report.txt << EOF

=== Server Description ===
This server is used for:
- Web hosting
- Database management
- File storage
- Backup operations
EOF
tail -7 system_report.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cat >> system_report.txt << EOF
> 
> === Server Description ===
> This server is used for:
> - Web hosting
> - Database management
> - File storage
> - Backup operations
> EOF
[student@lab ~]$ tail -7 system_report.txt

=== Server Description ===
This server is used for:
- Web hosting
- Database management
- File storage
- Backup operations
```

---

### 6. Комбинированное использование операторов

6.1 Поиск ошибок в системном журнале
Найдите все сообщения об ошибках в системном журнале и сохраните их в файл errors.log.

```sh
grep -i error /var/log/messages 2>/dev/null | tail -20 > errors.log
cat errors.log
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ grep -i error /var/log/messages 2>/dev/null | tail -20 > errors.log
[student@lab ~]$ cat errors.log
Feb  1 10:23:45 lab kernel: ACPI Error: No handler for Region
Feb  1 14:56:12 lab systemd: Failed to start service - error code 1
Feb  2 08:15:33 lab kernel: USB Error: device descriptor read/64
```

6.2 Создание отчета о дисковом пространстве
Создайте подробный отчет о использовании дискового пространства с фильтрацией и сортировкой.

```sh
echo "=== Disk Usage Report ===" > disk_report.txt
echo "Generated: $(date)" >> disk_report.txt
echo "" >> disk_report.txt
df -h | grep -v tmpfs | sort -k5 -rh >> disk_report.txt
cat disk_report.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ echo "=== Disk Usage Report ===" > disk_report.txt
[student@lab ~]$ echo "Generated: $(date)" >> disk_report.txt
[student@lab ~]$ echo "" >> disk_report.txt
[student@lab ~]$ df -h | grep -v tmpfs | sort -k5 -rh >> disk_report.txt
[student@lab ~]$ cat disk_report.txt
=== Disk Usage Report ===
Generated: Mon Feb  2 15:00:45 UTC 2026

/dev/sda1        20G  5.2G   14G  28% /
/dev/sdb1        50G  8.5G   39G  18% /data
Filesystem      Size  Used Avail Use% Mounted on
```

6.3 Анализ активных сетевых соединений
Найдите все установленные TCP соединения и сохраните результат с временной меткой.

```sh
echo "Network connections at $(date)" > connections.txt
netstat -tnp 2>/dev/null | grep ESTABLISHED >> connections.txt
cat connections.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ echo "Network connections at $(date)" > connections.txt
[student@lab ~]$ netstat -tnp 2>/dev/null | grep ESTABLISHED >> connections.txt
[student@lab ~]$ cat connections.txt
Network connections at Mon Feb  2 15:05:30 UTC 2026
tcp        0      0 192.168.1.100:22        192.168.1.50:54321      ESTABLISHED 5679/sshd
tcp        0      0 192.168.1.100:443       192.168.1.75:49876      ESTABLISHED 7890/nginx
```

---

### 7. Практические сценарии администрирования

7.1 Мониторинг использования памяти
Создайте скрипт мониторинга, который записывает использование памяти в лог-файл.

```sh
cat > memory_monitor.sh << 'EOF'
#!/bin/bash
LOG_FILE=memory.log
echo "=== Memory Check: $(date) ===" >> $LOG_FILE
free -h | grep -E "Mem|Swap" >> $LOG_FILE
echo "" >> $LOG_FILE
EOF
chmod +x memory_monitor.sh
./memory_monitor.sh
cat memory.log
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cat > memory_monitor.sh << 'EOF'
> #!/bin/bash
> LOG_FILE=memory.log
> echo "=== Memory Check: $(date) ===" >> $LOG_FILE
> free -h | grep -E "Mem|Swap" >> $LOG_FILE
> echo "" >> $LOG_FILE
> EOF
[student@lab ~]$ chmod +x memory_monitor.sh
[student@lab ~]$ ./memory_monitor.sh
[student@lab ~]$ cat memory.log
=== Memory Check: Mon Feb  2 15:10:15 UTC 2026 ===
Mem:           7.8Gi       2.1Gi       3.2Gi       156Mi       2.5Gi       5.4Gi
Swap:          2.0Gi          0B       2.0Gi

```

7.2 Поиск файлов, измененных за последние 24 часа
Найдите все файлы в /etc, измененные за последние 24 часа, и сохраните список в файл.

```sh
find /etc -type f -mtime -1 2>/dev/null | tee recent_changes.txt | wc -l
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /etc -type f -mtime -1 2>/dev/null | tee recent_changes.txt | wc -l
/etc/hostname
/etc/resolv.conf
/etc/machine-id
15
```

7.3 Создание сводного отчета о системе
Создайте комплексный отчет о состоянии системы, объединяющий различные источники информации.

```sh
cat > full_report.txt << EOF
====================================
SYSTEM STATUS REPORT
Generated: $(date)
====================================
EOF
echo "" >> full_report.txt
echo "HOSTNAME:" >> full_report.txt
hostname >> full_report.txt
echo "" >> full_report.txt
echo "KERNEL VERSION:" >> full_report.txt
uname -r >> full_report.txt
echo "" >> full_report.txt
echo "UPTIME:" >> full_report.txt
uptime >> full_report.txt
echo "" >> full_report.txt
echo "DISK USAGE:" >> full_report.txt
df -h / >> full_report.txt
cat full_report.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cat > full_report.txt << EOF
> ====================================
> SYSTEM STATUS REPORT
> Generated: $(date)
> ====================================
> EOF
[student@lab ~]$ echo "" >> full_report.txt
[student@lab ~]$ echo "HOSTNAME:" >> full_report.txt
[student@lab ~]$ hostname >> full_report.txt
[student@lab ~]$ echo "" >> full_report.txt
[student@lab ~]$ echo "KERNEL VERSION:" >> full_report.txt
[student@lab ~]$ uname -r >> full_report.txt
[student@lab ~]$ echo "" >> full_report.txt
[student@lab ~]$ echo "UPTIME:" >> full_report.txt
[student@lab ~]$ uptime >> full_report.txt
[student@lab ~]$ echo "" >> full_report.txt
[student@lab ~]$ echo "DISK USAGE:" >> full_report.txt
[student@lab ~]$ df -h / >> full_report.txt
[student@lab ~]$ cat full_report.txt
====================================
SYSTEM STATUS REPORT
Generated: Mon Feb  2 15:20:30 UTC 2026
====================================

HOSTNAME:
lab.local

KERNEL VERSION:
5.14.0-611.13.1.el9_7.x86_64

UPTIME:
 15:20:35 up 5 days,  3:45,  2 users,  load average: 0.15, 0.25, 0.20

DISK USAGE:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        20G  5.2G   14G  28% /
```

---

## Контрольные вопросы

1. В чем разница между операторами `>` и `>>`?
2. Как можно перенаправить стандартный поток ошибок в файл?
3. Для чего используется конвейер (pipe) `|`?
4. В каких случаях целесообразно использовать here-document `<<`?
5. Как можно одновременно вывести результат команды на экран и сохранить в файл?
6. Что произойдет, если использовать `>` для существующего файла?
7. Чем отличается `<` от `|` при передаче данных команде?

---

### Практическое задание для самостоятельной работы

Создайте автоматизированный скрипт мониторинга системы, который:
1. Собирает информацию о системе (hostname, uptime, kernel version)
2. Проверяет использование диска и памяти
3. Находит процессы, использующие более 50% CPU
4. Сохраняет всю информацию в файл с временной меткой
5. Добавляет разделители между секциями отчета

---

### Заключение

В данной практической работе вы изучили:
- Использование конвейеров для связывания команд
- Перенаправление вывода в файлы
- Добавление данных в существующие файлы
- Перенаправление ввода из файлов
- Использование here-document для создания многострочного содержимого
- Комбинированное применение операторов для решения реальных административных задач

Эти навыки являются фундаментальными для автоматизации рутинных задач и создания эффективных скриптов мониторинга и администрирования Linux-систем.

---

### Вопросы для самопроверки

1. Как называется стандартный канал, перенаправляемый командой `date 1> now.txt`?
    <details>
    <summary>Вариант ответа</summary>

    Стандартный вывод или **stdout**
    
    </details>
<br> 


2. При попытке перезаписать файл с помощью перенаправления пользователь получает ошибку, сообщающую, что опция **noclobber** включена. Как можно отключить опцию **noclobber** для текущей сессии?
    <details>
    <summary>Вариант ответа</summary>

    `set +C` или `set +o noclobber
    
    </details>
<br> 


3. Каков будет результат выполнения команды `cat <<.>/dev/stdout`?
    <details>
    <summary>Вариант ответа</summary>

    Bash перейдет в режим ввода Heredoc и выйдет из него, когда в строке появится точка. Набранный текст будет перенаправлен в **stdout** (выведен на экран).
    
    </details>
<br> 


4. Команда `cat /proc/cpu_info` выводит сообщение об ошибке, поскольку **/proc/cpu_info** не существует. Команда `cat /proc/cpu_info 2>1` перенаправляет сообщение об ошибке куда?
    <details>
    <summary>Вариант ответа</summary>

    К файлу с именем **1** в текущем каталоге.
    
    </details>
<br>    


5. Будет ли по-прежнему возможно отбрасывать содержимое, отправляемое в **/dev/null**, если для текущего сеанса оболочки включена опция **noclobber**?
    <details>
    <summary>Вариант ответа</summary>

    Да. **/dev/null** - это специальный файл, на который не действует **noclobber**.
    
    </details>
<br> 


6. Как, не используя `echo`, перенаправить содержимое переменной `$USER` на **stdin** команды `sha1sum`?
    <details>
    <summary>Вариант ответа</summary>

    ```sh
    $ sha1sum <<<$USER
    ```
    
    </details>
<br> 


7. Ядро Linux хранит в каталоге **/proc/PID/fd/** символические ссылки на каждый файл, открытый процессом, где **PID** - идентификационный номер соответствующего процесса. Как системный администратор может использовать этот каталог для проверки местоположения лог-файлов, открытых **nginx**, если предположить, что его **PID** равен **1234**?
    <details>
    <summary>Вариант ответа</summary>

    Выполнив команду 
    ```sh
    ls -l /proc/1234/fd
    ```
    вы увидите цели каждой символической ссылки в каталоге.
    
    </details>
<br> 