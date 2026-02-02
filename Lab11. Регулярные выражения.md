## Практическая работа 11. 
## Регулярные выражения.

> Соответствие LPI101: (103.7 Search text files using regular expressions)

---
### Практические задания


## Цель работы
Освоить практические навыки поиска информации в файлах и файловой системе Linux с использованием команд grep и find (с регулярными выражениями). Научиться применять регулярные выражения для решения типичных административных задач.

---

### 1. Базовое использование grep для анализа системных журналов

1.1 Поиск ошибок в системном журнале
Вам необходимо найти все записи об ошибках в системном журнале. Используйте команду grep для поиска строк, содержащих слово "error" в файле /var/log/messages (или /var/log/syslog в системах на базе Debian/Ubuntu).

```sh
sudo grep "error" /var/log/messages
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep "error" /var/log/messages
Jan 15 10:23:45 lab kernel: ACPI Error: Method parse/execution failed
Jan 15 14:32:11 lab systemd: Failed with error code 1
Jan 16 08:15:22 lab NetworkManager: error: connection activation failed
```

1.2 Поиск с игнорированием регистра
Найдите все записи, содержащие слово "failed" в любом регистре (Failed, FAILED, failed) в журнале аутентификации.

```sh
sudo grep -i "failed" /var/log/secure
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -i "failed" /var/log/secure
Jan 15 09:12:34 lab sshd[1234]: Failed password for root from 192.168.1.100
Jan 15 09:12:38 lab sshd[1234]: FAILED LOGIN attempt for user admin
Jan 16 11:23:45 lab sudo: user1 : command failed ; TTY=pts/0
```

1.3 Подсчет количества совпадений
Подсчитайте, сколько раз встречаются записи о SSH-подключениях в журнале.

```sh
sudo grep -c "sshd" /var/log/secure
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -c "sshd" /var/log/secure
47
```

---

### 2. Использование grep с контекстом вывода

2.1 Вывод строк с контекстом после совпадения
Найдите записи о перезагрузке системы и выведите 3 строки после каждого совпадения для анализа причин.

```sh
sudo grep -A 3 "reboot" /var/log/messages
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -A 3 "reboot" /var/log/messages
Jan 14 15:30:12 lab systemd: System is rebooting
Jan 14 15:30:13 lab kernel: Restarting system
Jan 14 15:30:45 lab kernel: Linux version 5.14.0
Jan 14 15:30:46 lab systemd: Starting system initialization
```

2.2 Вывод строк с контекстом до и после совпадения
Найдите записи об ошибках диска с контекстом в 2 строки до и после для понимания последовательности событий.

```sh
sudo grep -B 2 -A 2 "disk error" /var/log/messages
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -B 2 -A 2 "disk error" /var/log/messages
Jan 15 10:22:43 lab kernel: ata1: SATA link up
Jan 15 10:22:44 lab kernel: ata1.00: configured for UDMA/133
Jan 15 10:22:45 lab kernel: ata1: disk error detected
Jan 15 10:22:46 lab kernel: ata1: exception Emask 0x0
Jan 15 10:22:47 lab kernel: ata1: attempting recovery
```

---

### 3. Grep с Bracket Expressions (классы символов)

3.1 Поиск IP-адресов в журнале
Найдите все строки, содержащие IP-адреса, используя выражение для поиска цифр.

```sh
sudo grep -E "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" /var/log/secure
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -E "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" /var/log/secure
Jan 15 09:12:34 lab sshd[1234]: Failed password from 192.168.1.100 port 52341
Jan 15 10:45:22 lab sshd[1567]: Accepted publickey from 10.0.0.50 port 44219
Jan 16 08:30:11 lab sshd[2341]: Connection from 172.16.0.25 port 33891
```

3.2 Поиск строк, начинающихся с даты
Найдите все строки в журнале, которые начинаются с названия месяца (Jan, Feb, Mar и т.д.).

```sh
sudo grep "^[A-Z][a-z][a-z]" /var/log/messages | head -5
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep "^[A-Z][a-z][a-z]" /var/log/messages | head -5
Jan 15 10:23:45 lab kernel: ACPI Error detected
Jan 15 14:32:11 lab systemd: Starting service
Feb 01 08:15:22 lab NetworkManager: connection activated
Feb 01 09:30:45 lab chronyd: System clock synchronized
Feb 02 07:12:33 lab systemd-logind: New session started
```

3.3 Поиск строк с буквами верхнего регистра
Найдите строки, содержащие слова только из заглавных букв (обычно это уровни логирования: ERROR, WARNING, INFO).

```sh
sudo grep -E "\b[A-Z]{3,}\b" /var/log/messages | head -5
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -E "\b[A-Z]{3,}\b" /var/log/messages | head -5
Jan 15 10:23:45 lab kernel: ERROR: Device not found
Jan 15 11:45:12 lab systemd: WARNING: Service timeout
Jan 16 08:22:33 lab kernel: INFO: Task completed successfully
Jan 16 09:15:44 lab NetworkManager: DEBUG: Connection state changed
Jan 16 10:30:22 lab sshd: NOTICE: User logged in
```

---

### 4. Grep с квантификаторами

4.1 Поиск неудачных попыток входа с использованием квантификаторов
Найдите записи о неудачных попытках входа, где пароль был введен неверно несколько раз подряд.

```sh
sudo grep -E "Failed password.*[0-9]+ times" /var/log/secure
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -E "Failed password.*[0-9]+ times" /var/log/secure
Jan 15 09:15:45 lab sshd: Failed password for invalid user admin 3 times
Jan 16 10:22:33 lab sshd: Failed password for root 5 times
```

4.2 Поиск строк с повторяющимися словами
Найдите строки, где слово "error" или "fail" встречается несколько раз.

```sh
sudo grep -E "(error|fail).*(error|fail)" /var/log/messages
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -E "(error|fail).*(error|fail)" /var/log/messages
Jan 15 12:34:56 lab kernel: error reading disk, operation failed
Jan 16 08:45:23 lab systemd: service start failed: error code 127
Jan 16 11:22:11 lab app: connection error, retry failed
```

4.3 Поиск MAC-адресов
Найдите все MAC-адреса в системных журналах, используя квантификаторы для точного совпадения.

```sh
sudo grep -E "([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}" /var/log/messages
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -E "([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}" /var/log/messages
Jan 15 08:30:12 lab NetworkManager: device (eth0), MAC: 52:54:00:12:34:56
Jan 16 09:15:44 lab kernel: eth1: link up, MAC address: aa:bb:cc:dd:ee:ff
Jan 16 10:45:22 lab dhclient: DHCPREQUEST on eth0 to 192.168.1.1 (00:11:22:33:44:55)
```

---

### 5. Комбинирование grep с другими командами

5.1 Поиск и сортировка уникальных IP-адресов
Найдите все уникальные IP-адреса, которые пытались подключиться по SSH, и отсортируйте их.

```sh
sudo grep "Failed password" /var/log/secure | grep -oE "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" | sort -u
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep "Failed password" /var/log/secure | grep -oE "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" | sort -u
10.0.0.15
172.16.1.100
192.168.1.50
192.168.1.100
203.0.113.45
```

5.2 Подсчет количества ошибок по типам
Найдите и подсчитайте количество различных типов ошибок в журнале.

```sh
sudo grep -i "error" /var/log/messages | awk '{print $5}' | sort | uniq -c | sort -rn | head -5
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep -i "error" /var/log/messages | awk '{print $5}' | sort | uniq -c | sort -rn | head -5
     45 kernel:
     23 systemd:
     18 NetworkManager:
     12 sshd:
      8 chronyd:
```

---

### 6. Базовое использование команды find

6.1 Поиск всех конфигурационных файлов
Найдите все файлы с расширением .conf в каталоге /etc.

```sh
sudo find /etc -name "*.conf"
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /etc -name "*.conf"
/etc/resolv.conf
/etc/nsswitch.conf
/etc/yum.conf
/etc/ssh/sshd_config
/etc/systemd/system.conf
/etc/chrony.conf
```

6.2 Поиск файлов по размеру
Найдите все лог-файлы в /var/log размером больше 10 МБ, которые можно архивировать.

```sh
sudo find /var/log -type f -size +10M
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /var/log -type f -size +10M
/var/log/messages
/var/log/secure
/var/log/audit/audit.log
/var/log/journal/a1b2c3d4/system.journal
```

6.3 Поиск файлов, измененных за последние 24 часа
Найдите все файлы в /var/log, которые были изменены за последние сутки.

```sh
sudo find /var/log -type f -mtime -1
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /var/log -type f -mtime -1
/var/log/messages
/var/log/secure
/var/log/cron
/var/log/maillog
/var/log/boot.log
```

---

### 7. Find с регулярными выражениями

7.1 Поиск файлов с использованием регулярных выражений
Найдите все файлы в /etc, имена которых начинаются с "host" и заканчиваются на ".conf".

```sh
sudo find /etc -type f -regex ".*/host.*\.conf"
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /etc -type f -regex ".*/host.*\.conf"
/etc/host.conf
/etc/hosts.conf
/etc/hostname.conf
```

7.2 Поиск лог-файлов с датой в имени
Найдите все лог-файлы, в названии которых содержится дата в формате YYYYMMDD.

```sh
sudo find /var/log -type f -regex ".*[0-9]{8}.*\.log"
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /var/log -type f -regex ".*[0-9]{8}.*\.log"
/var/log/messages-20260115.log
/var/log/secure-20260120.log
/var/log/maillog-20260125.log
/var/log/audit/audit-20260128.log
```

7.3 Поиск конфигурационных файлов с числами в названии
Найдите конфигурационные файлы в /etc, содержащие цифры в имени файла.

```sh
sudo find /etc -type f -regex ".*/[a-z]*[0-9]+[a-z]*\.conf"
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /etc -type f -regex ".*/[a-z]*[0-9]+[a-z]*\.conf"
/etc/yum.repos.d/Rocky-8.conf
/etc/audit/audit-1.conf
/etc/security/limits.d/20-nproc.conf
/etc/rsyslog.d/50-default.conf
```

---

### 8. Find с выполнением команд

8.1 Поиск и удаление старых лог-файлов
Найдите все файлы с расширением .log в /tmp, которые старше 7 дней, и выведите их список (без удаления для безопасности).

```sh
sudo find /tmp -name "*.log" -type f -mtime +7 -ls
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /tmp -name "*.log" -type f -mtime +7 -ls
1234567   8 -rw-r--r--   1 root   root   5432 Jan 10 10:23 /tmp/old_app.log
1234568  16 -rw-r--r--   1 student student 12456 Jan 08 15:45 /tmp/test.log
1234569   4 -rw-------   1 apache apache  2048 Jan 05 08:30 /tmp/error.log
```

8.2 Поиск и изменение прав доступа
Найдите все файлы .sh в домашнем каталоге и выведите их текущие права доступа.

```sh
find ~/ -name "*.sh" -type f -exec ls -lh {} \;
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ find ~/ -name "*.sh" -type f -exec ls -lh {} \;
-rw-r--r-- 1 student student 1.2K Jan 15 10:30 /home/student/backup.sh
-rwxr-xr-x 1 student student 2.3K Jan 20 14:15 /home/student/scripts/deploy.sh
-rw-r--r-- 1 student student  856 Jan 25 09:45 /home/student/tools/monitor.sh
```

8.3 Поиск пустых файлов и каталогов
Найдите все пустые файлы в домашнем каталоге пользователя.

```sh
find ~/ -type f -empty
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ find ~/ -type f -empty
/home/student/.cache/placeholder.txt
/home/student/temp/empty.log
/home/student/Downloads/readme.txt
```

---

### 9. Комбинирование find и grep

9.1 Поиск конфигурационных файлов, содержащих определенные настройки
Найдите все конфигурационные файлы в /etc, которые содержат строки с настройками IPv4.

```sh
sudo find /etc -name "*.conf" -type f -exec grep -l "ipv4" {} \;
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /etc -name "*.conf" -type f -exec grep -l "ipv4" {} \;
/etc/sysctl.conf
/etc/ssh/sshd_config
/etc/NetworkManager/NetworkManager.conf
/etc/firewalld/firewalld.conf
```

9.2 Поиск скриптов с конкретными командами
Найдите все shell-скрипты, содержащие команду systemctl.

```sh
find /usr/local/bin /home -name "*.sh" -type f 2>/dev/null -exec grep -l "systemctl" {} \;
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ find /usr/local/bin /home -name "*.sh" -type f 2>/dev/null -exec grep -l "systemctl" {} \;
/usr/local/bin/service-manager.sh
/home/student/scripts/restart-services.sh
/home/student/automation/check-status.sh
```

9.3 Поиск логов, содержащих ошибки, за последнюю неделю
Найдите все лог-файлы, измененные за последние 7 дней, которые содержат слово "error".

```sh
sudo find /var/log -name "*.log" -type f -mtime -7 -exec grep -l "error" {} \;
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /var/log -name "*.log" -type f -mtime -7 -exec grep -l "error" {} \;
/var/log/messages.log
/var/log/httpd/error.log
/var/log/mysql/error.log
/var/log/application.log
```

---

### 10. Расширенные сценарии использования

10.1 Анализ попыток несанкционированного доступа
Найдите все IP-адреса, с которых было более 5 неудачных попыток входа по SSH.

```sh
sudo grep "Failed password" /var/log/secure | grep -oE "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" | sort | uniq -c | sort -rn | awk '$1 > 5 {print $2, "("$1" attempts)"}'
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo grep "Failed password" /var/log/secure | grep -oE "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" | sort | uniq -c | sort -rn | awk '$1 > 5 {print $2, "("$1" attempts)"}'
192.168.1.100 (15 attempts)
203.0.113.45 (12 attempts)
10.0.0.15 (8 attempts)
172.16.1.50 (6 attempts)
```

10.2 Поиск больших файлов для освобождения места
Найдите топ-10 самых больших файлов в системе (исключая /proc, /sys, /dev).

```sh
sudo find / -type f -not -path "/proc/*" -not -path "/sys/*" -not -path "/dev/*" -printf "%s %p\n" 2>/dev/null | sort -rn | head -10 | awk '{size=$1/1024/1024; printf "%.2f MB\t%s\n", size, $2}'
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find / -type f -not -path "/proc/*" -not -path "/sys/*" -not -path "/dev/*" -printf "%s %p\n" 2>/dev/null | sort -rn | head -10 | awk '{size=$1/1024/1024; printf "%.2f MB\t%s\n", size, $2}'
1024.50 MB      /var/log/journal/system.journal
856.23 MB       /var/lib/mysql/ibdata1
512.00 MB       /var/log/audit/audit.log
345.67 MB       /home/student/backup.tar.gz
256.89 MB       /var/cache/yum/packages/kernel.rpm
198.45 MB       /var/log/messages
156.78 MB       /opt/application/app.jar
```

10.3 Поиск конфигурационных файлов с устаревшими настройками
Найдите все конфигурационные файлы, которые не изменялись более года (могут содержать устаревшие настройки).

```sh
sudo find /etc -name "*.conf" -type f -mtime +365 -ls
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ sudo find /etc -name "*.conf" -type f -mtime +365 -ls
1234567  4 -rw-r--r--  1 root root  2048 Jan 15 2024 /etc/legacy-app.conf
1234568  8 -rw-r--r--  1 root root  4096 Mar 20 2023 /etc/old-service.conf
1234569  4 -rw-------  1 root root  1024 Jun 10 2023 /etc/deprecated.conf
```

---

### Контрольные вопросы

1. В чем разница между использованием grep с ключом -E и без него?
2. Как найти файлы, которые были изменены между 7 и 14 днями назад, используя find?
3. Объясните разницу между -name и -regex в команде find.
4. Какие символы нужно экранировать при использовании регулярных выражений в grep?
5. Как можно оптимизировать поиск больших файлов, если известно, что они находятся в определенном каталоге?
6. Почему важно использовать sudo при работе с системными журналами в /var/log?

---

### Практическое задание для самостоятельной работы

Создайте bash-скрипт, который:
1. Находит все IP-адреса с неудачными попытками входа за сегодня
2. Подсчитывает количество попыток для каждого IP
3. Если количество попыток больше 10, добавляет IP в файл /tmp/blocked_ips.txt
4. Выводит отчет в формате: "IP: количество_попыток"

---

### Заключение

В данной практической работе вы изучили:
- Основы работы с grep для анализа системных журналов
- Использование регулярных выражений и квантификаторов в grep
- Применение команды find для поиска файлов по различным критериям
- Комбинирование grep и find для решения сложных административных задач
- Практические сценарии, встречающиеся в повседневной работе системного администратора

Эти навыки являются фундаментальными для эффективного администрирования Linux-систем и позволят вам быстро находить необходимую информацию в большом количестве данных.

---

### Вопросы для самопроверки
1. Какое расширенное регулярное выражение будет соответствовать любому адресу электронной почты, например, info@example.org?
    <details>
    <summary>Вариант ответа</summary>

    ```sh
    egrep "\S+@\S+\.\S+"
    ```
    
    </details>
<br> 



2. Какое расширенное регулярное выражение будет соответствовать только любому IPv4-адресу в стандартном точечно-квадратичном формате, например **192.168.15.1**?
    <details>
    <summary>Вариант ответа</summary>

    ```sh
    egrep "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}"
    ```
    
    </details>
<br> 



3. Как с помощью команды `grep` перечислить содержимое файла **/etc/services**, отбросив все комментарии (строки, начинающиеся с `#`)?
    <details>
    <summary>Вариант ответа</summary>

    ```
    grep -v ^# /etc/services
    ```
    
    </details>
<br> 



4. Файл **domains.txt** содержит список доменных имен, по одному в строке. Как можно использовать команду `egrep`, чтобы перечислить только домены **.org** или **.com**?
    <details>
    <summary>Вариант ответа</summary>

    ```sh
    egrep ".org$|.com$" domains.txt
    ```
    
    </details>
<br> 



5. Команда `less` является стандартным пагинатором для отображения длинных текстовых файлов в среде shell. Набрав `/`, можно ввести регулярное выражение в строку поиска для перехода к первому соответствующему совпадению. Чтобы остаться в текущей позиции документа и выделять только соответствующие совпадения, какую комбинацию клавиш следует ввести в строке поиска?
    <details>
    <summary>Вариант ответа</summary>

    Нажатие клавиш `Ctrl + K` перед вводом поискового выражения.
    
    </details>
<br> 



6. В меньшей степени, как можно отфильтровать вывод, чтобы отображались только строки, соответствующие регулярному выражению?
    <details>
    <summary>Вариант ответа</summary>

    Нажав клавишу `&` и введя поисковое выражение.
    
    </details>
<br> 





7. Какую опцию следует задать для `grep`, чтобы правильно отфильтровать вывод, полученный командой `find`, выполненной с опцией `-print0`?
   
    <details>
    <summary>Вариант ответа</summary>

    Опция `-z` или `--null-data`, как в выражении `find . -print0 | grep -z`.
    
    </details>
<br> 


8. Какую опцию следует задать для `grep`, чтобы он подсчитывал совпадающие строки, а не выводил их на экран?
    <details>
    <summary>Вариант ответа</summary>

    Опция `-c`
    
    </details>
<br> 
