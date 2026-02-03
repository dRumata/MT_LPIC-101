## Практическая работа 4. 
## FHS, правила размещения файлов.

> Соответствие LPI101: (104.7 Find system files and place files in the correct location) 

---

### Цель работы
Изучить команды поиска файлов в Linux, познакомиться с иерархией файловой системы (FHS), научиться находить файлы по различным критериям и выполнять действия над найденными файлами.

---
### Практические задания
---
### Подготовка тестовой среды

Перед началом выполнения практических заданий необходимо создать тестовую структуру файлов и каталогов. Выполните следующий скрипт для подготовки (доступен на ВМ, запустите labv04prep.sh):

```sh
labv04prep.sh
```

или создайте скрипт и выполните его или выполните каждую команду последовательно вручную:

```sh
#!/bin/bash
# Создание тестового каталога
mkdir -p ~/lab_search/logs ~/lab_search/data ~/lab_search/temp ~/lab_search/backup

# Создание файлов различных размеров
dd if=/dev/zero of=~/lab_search/data/small_file.dat bs=1K count=10 2>/dev/null
dd if=/dev/zero of=~/lab_search/data/medium_file.dat bs=1M count=5 2>/dev/null
dd if=/dev/zero of=~/lab_search/data/large_file.dat bs=1M count=50 2>/dev/null

# Создание log-файлов с разными датами
touch ~/lab_search/logs/app.log
touch ~/lab_search/logs/system.log
touch ~/lab_search/logs/error.log
sleep 2
touch ~/lab_search/logs/access.log

# Создание файлов со специфическими правами доступа
touch ~/lab_search/temp/public.txt
chmod 644 ~/lab_search/temp/public.txt
touch ~/lab_search/temp/private.txt
chmod 600 ~/lab_search/temp/private.txt
touch ~/lab_search/temp/executable.sh
chmod 755 ~/lab_search/temp/executable.sh

# Создание старых файлов для имитации бэкапов
touch -d "2024-01-15" ~/lab_search/backup/old_backup_2024-01.tar.gz
touch -d "2024-12-01" ~/lab_search/backup/backup_2024-12.tar.gz
touch ~/lab_search/backup/current_backup.tar.gz

# Создание различных конфигурационных файлов
echo "# Test config" > ~/lab_search/data/app.conf
echo "# Database config" > ~/lab_search/data/db.conf
echo "#!/bin/bash" > ~/lab_search/temp/test_script.sh
chmod +x ~/lab_search/temp/test_script.sh

echo "Тестовая среда создана успешно!"
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir -p ~/lab_search/logs ~/lab_search/data ~/lab_search/temp ~/lab_search/backup
[student@lab ~]$ dd if=/dev/zero of=~/lab_search/data/small_file.dat bs=1K count=10 2>/dev/null
[student@lab ~]$ dd if=/dev/zero of=~/lab_search/data/medium_file.dat bs=1M count=5 2>/dev/null
[student@lab ~]$ dd if=/dev/zero of=~/lab_search/data/large_file.dat bs=1M count=50 2>/dev/null
...
[student@lab ~]$ echo "Тестовая среда создана успешно!"
Тестовая среда создана успешно!
```

---

### 1. Основы команды find

1.1 Поиск всех файлов в каталоге
Найдите все файлы и каталоги в тестовом каталоге ~/lab_search.

```sh
find ~/lab_search
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search
/home/student/lab_search
/home/student/lab_search/logs
/home/student/lab_search/logs/app.log
/home/student/lab_search/logs/system.log
/home/student/lab_search/logs/error.log
/home/student/lab_search/logs/access.log
/home/student/lab_search/data
/home/student/lab_search/data/small_file.dat
/home/student/lab_search/data/medium_file.dat
/home/student/lab_search/data/large_file.dat
/home/student/lab_search/data/app.conf
/home/student/lab_search/data/db.conf
/home/student/lab_search/temp
/home/student/lab_search/temp/public.txt
/home/student/lab_search/temp/private.txt
/home/student/lab_search/temp/executable.sh
/home/student/lab_search/temp/test_script.sh
/home/student/lab_search/backup
/home/student/lab_search/backup/old_backup_2024-01.tar.gz
/home/student/lab_search/backup/backup_2024-12.tar.gz
/home/student/lab_search/backup/current_backup.tar.gz
```

1.2 Поиск только файлов определенного типа
Найдите только обычные файлы (не каталоги) в каталоге ~/lab_search.

```sh
find ~/lab_search -type f
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f
/home/student/lab_search/logs/app.log
/home/student/lab_search/logs/system.log
/home/student/lab_search/logs/error.log
/home/student/lab_search/logs/access.log
/home/student/lab_search/data/small_file.dat
/home/student/lab_search/data/medium_file.dat
/home/student/lab_search/data/large_file.dat
/home/student/lab_search/data/app.conf
/home/student/lab_search/data/db.conf
/home/student/lab_search/temp/public.txt
/home/student/lab_search/temp/private.txt
/home/student/lab_search/temp/executable.sh
/home/student/lab_search/temp/test_script.sh
/home/student/lab_search/backup/old_backup_2024-01.tar.gz
/home/student/lab_search/backup/backup_2024-12.tar.gz
/home/student/lab_search/backup/current_backup.tar.gz
```

### 1.3 Поиск файлов по имени
Найдите все файлы с расширением .log в каталоге ~/lab_search.

```sh
find ~/lab_search -type f -name "*.log"
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -name "*.log"
/home/student/lab_search/logs/app.log
/home/student/lab_search/logs/system.log
/home/student/lab_search/logs/error.log
/home/student/lab_search/logs/access.log
```

---

### 2. Поиск файлов по размеру

2.1 Поиск файлов больше определенного размера
Вам необходимо найти все файлы размером более 1 МБ в каталоге ~/lab_search. Это типичная задача при поиске больших лог-файлов или данных, занимающих много места.

```sh
find ~/lab_search -type f -size +1M
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -size +1M
/home/student/lab_search/data/medium_file.dat
/home/student/lab_search/data/large_file.dat
```

2.2 Поиск файлов меньше определенного размера
Найдите все файлы размером менее 100 килобайт в каталоге ~/lab_search.

```sh
find ~/lab_search -type f -size -100k
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -size -100k
/home/student/lab_search/logs/app.log
/home/student/lab_search/logs/system.log
/home/student/lab_search/logs/error.log
/home/student/lab_search/logs/access.log
/home/student/lab_search/data/small_file.dat
/home/student/lab_search/data/app.conf
/home/student/lab_search/data/db.conf
/home/student/lab_search/temp/public.txt
/home/student/lab_search/temp/private.txt
/home/student/lab_search/temp/executable.sh
/home/student/lab_search/temp/test_script.sh
/home/student/lab_search/backup/old_backup_2024-01.tar.gz
/home/student/lab_search/backup/backup_2024-12.tar.gz
/home/student/lab_search/backup/current_backup.tar.gz
```

2.3 Поиск файлов в диапазоне размеров
Найдите файлы размером от 1 МБ до 10 МБ. Используйте комбинацию условий -size +1M и -size -10M.

```sh
find ~/lab_search -type f -size +1M -size -10M
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -size +1M -size -10M
/home/student/lab_search/data/medium_file.dat
```

---

### 3. Поиск файлов по дате модификации

3.1 Поиск файлов, измененных за последние сутки
Вам нужно найти все файлы, которые были изменены за последние 24 часа. Это полезно для отслеживания недавних изменений в системе.

```sh
find ~/lab_search -type f -mtime -1
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -mtime -1
/home/student/lab_search/logs/app.log
/home/student/lab_search/logs/system.log
/home/student/lab_search/logs/error.log
/home/student/lab_search/logs/access.log
/home/student/lab_search/data/small_file.dat
/home/student/lab_search/data/medium_file.dat
/home/student/lab_search/data/large_file.dat
/home/student/lab_search/data/app.conf
/home/student/lab_search/data/db.conf
/home/student/lab_search/temp/public.txt
/home/student/lab_search/temp/private.txt
/home/student/lab_search/temp/executable.sh
/home/student/lab_search/temp/test_script.sh
/home/student/lab_search/backup/current_backup.tar.gz
```

3.2 Поиск старых файлов
Найдите файлы, которые не изменялись более 30 дней. Такой поиск помогает найти устаревшие данные для архивации или удаления.

```sh
find ~/lab_search -type f -mtime +30
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -mtime +30
/home/student/lab_search/backup/old_backup_2024-01.tar.gz
/home/student/lab_search/backup/backup_2024-12.tar.gz
```

3.3 Поиск файлов, измененных в определенный период
Найдите файлы, измененные от 30 до 60 дней назад.

```sh
find ~/lab_search -type f -mtime +30 -mtime -60
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -mtime +30 -mtime -60
/home/student/lab_search/backup/backup_2024-12.tar.gz
```

---

### 4. Поиск файлов по правам доступа

4.1 Поиск файлов с конкретными правами доступа
Найдите все файлы с правами доступа 644 (rw-r--r--). Это стандартные права для обычных файлов.

```sh
find ~/lab_search -type f -perm 644
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -perm 644
/home/student/lab_search/logs/app.log
/home/student/lab_search/logs/system.log
/home/student/lab_search/logs/error.log
/home/student/lab_search/logs/access.log
/home/student/lab_search/data/small_file.dat
/home/student/lab_search/data/medium_file.dat
/home/student/lab_search/data/large_file.dat
/home/student/lab_search/data/app.conf
/home/student/lab_search/data/db.conf
/home/student/lab_search/temp/public.txt
/home/student/lab_search/backup/old_backup_2024-01.tar.gz
/home/student/lab_search/backup/backup_2024-12.tar.gz
/home/student/lab_search/backup/current_backup.tar.gz
```

4.2 Поиск исполняемых файлов
Найдите все файлы, доступные для выполнения владельцем (бит выполнения установлен). Это важно для аудита безопасности.

```sh
find ~/lab_search -type f -perm -100
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -perm -100
/home/student/lab_search/temp/executable.sh
/home/student/lab_search/temp/test_script.sh
```

4.3 Поиск файлов, доступных для записи группой или остальными
Найдите потенциально небезопасные файлы, доступные для записи группой или другими пользователями. Это критично для аудита безопасности.

```sh
find ~/lab_search -type f -perm /022
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -perm /022
[student@lab ~]$
```

---

### 5. Использование find с опцией -exec

5.1 Вывод подробной информации о найденных файлах
Найдите все файлы .conf и выведите для них подробную информацию с помощью ls -lh. Это полезно для проверки прав доступа и размеров конфигурационных файлов.

```sh
find ~/lab_search -type f -name "*.conf" -exec ls -lh {} \;
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -name "*.conf" -exec ls -lh {} \;
-rw-r--r--. 1 student student 14 Feb  2 10:30 /home/student/lab_search/data/app.conf
-rw-r--r--. 1 student student 19 Feb  2 10:30 /home/student/lab_search/data/db.conf
```

5.2 Изменение прав доступа для найденных файлов
Найдите все .sh скрипты и установите для них права выполнения. Это типичная задача после развертывания скриптов.

```sh
find ~/lab_search -type f -name "*.sh" -exec chmod +x {} \;
find ~/lab_search -type f -name "*.sh" -exec ls -l {} \;
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -name "*.sh" -exec chmod +x {} \;
[student@lab ~]$ find ~/lab_search -type f -name "*.sh" -exec ls -l {} \;
-rwxr-xr-x. 1 student student 0 Feb  2 10:30 /home/student/lab_search/temp/executable.sh
-rwxr-xr-x. 1 student student 11 Feb  2 10:30 /home/student/lab_search/temp/test_script.sh
```

5.3 Копирование найденных файлов
Найдите все лог-файлы старше 1 дня и скопируйте их в каталог архива. Сначала создайте каталог для архива.

```sh
mkdir -p ~/lab_search/archive
find ~/lab_search/logs -type f -name "*.log" -mtime +0 -exec cp {} ~/lab_search/archive/ \;
ls -l ~/lab_search/archive/
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir -p ~/lab_search/archive
[student@lab ~]$ find ~/lab_search/logs -type f -name "*.log" -mtime +0 -exec cp {} ~/lab_search/archive/ \;
[student@lab ~]$ ls -l ~/lab_search/archive/
total 0
-rw-r--r--. 1 student student 0 Feb  2 10:35 access.log
-rw-r--r--. 1 student student 0 Feb  2 10:35 app.log
-rw-r--r--. 1 student student 0 Feb  2 10:35 error.log
-rw-r--r--. 1 student student 0 Feb  2 10:35 system.log
```

---

### 6. Работа с командой locate

6.1 Быстрый поиск файлов по имени
Выполните поиск всех файлов passwd в системе с помощью команды locate. Эта команда работает быстрее find, так как использует предварительно построенную базу данных.

```sh
locate passwd
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ locate passwd
/etc/passwd
/etc/passwd-
/etc/pam.d/passwd
/etc/security/opasswd
/usr/bin/passwd
/usr/share/man/man1/passwd.1.gz
/usr/share/man/man5/passwd.5.gz
...
```

6.2 Поиск с ограничением количества результатов
Найдите файлы, содержащие слово "conf" в имени, но ограничьте вывод первыми 10 результатами.

```sh
locate -l 10 conf
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ locate -l 10 conf
/etc/asound.conf
/etc/dleyna-server-service.conf
/etc/dracut.conf
/etc/e2fsck.conf
/etc/fprintd.conf
/etc/fuse.conf
/etc/host.conf
/etc/idmapd.conf
/etc/kdump.conf
/etc/krb5.conf
```

6.3 Поиск с учетом регистра
Найдите файлы, содержащие точное совпадение "System" (с заглавной буквы) в имени, используя опцию для поиска с учетом регистра.

```sh
locate -i system.log
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ locate -i system.log
/home/student/lab_search/archive/system.log
/home/student/lab_search/logs/system.log
```

---

### 7. Обновление базы данных locate

7.1 Создание нового файла и попытка поиска
Создайте новый файл и попробуйте найти его с помощью locate. Вы увидите, что файл не найден, так как база данных не обновлена.

```sh
touch ~/lab_search/new_test_file.txt
locate new_test_file.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ touch ~/lab_search/new_test_file.txt
[student@lab ~]$ locate new_test_file.txt
[student@lab ~]$
```

7.2 Обновление базы данных locate
Обновите базу данных locate с помощью команды updatedb (требуются права суперпользователя). Затем повторите поиск.

```sh
sudo updatedb
locate new_test_file.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sudo updatedb
[student@lab ~]$ locate new_test_file.txt
/home/student/lab_search/new_test_file.txt
```

---

### 8. Команды which и type

8.1 Поиск расположения исполняемого файла команды
Вам необходимо узнать точное расположение исполняемого файла команды find в системе.

```sh
which find
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ which find
/usr/bin/find
```

8.2 Определение типа команды
Определите, является ли команда cd внешней программой или встроенной командой оболочки.

```sh
type cd
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ type cd
cd is a shell builtin
```

8.3 Получение полной информации о команде
Получите полную информацию о команде locate, включая все возможные пути и типы.

```sh
type -a locate
which locate
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ type -a locate
locate is /usr/bin/locate
[student@lab ~]$ which locate
/usr/bin/locate
```

---

### 9. Изучение иерархии файловой системы Linux (FHS)

9.1 Поиск конфигурационных файлов в /etc
Согласно FHS, каталог /etc содержит конфигурационные файлы системы. Найдите все файлы .conf в каталоге /etc (только на первом уровне, без рекурсии).

```sh
find /etc -maxdepth 1 -type f -name "*.conf"
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /etc -maxdepth 1 -type f -name "*.conf"
/etc/asound.conf
/etc/dracut.conf
/etc/e2fsck.conf
/etc/fprintd.conf
/etc/fuse.conf
/etc/host.conf
/etc/idmapd.conf
/etc/kdump.conf
/etc/krb5.conf
/etc/ld.so.conf
/etc/libaudit.conf
/etc/locale.conf
/etc/man_db.conf
/etc/mke2fs.conf
/etc/nsswitch.conf
/etc/resolv.conf
/etc/rsyslog.conf
...
```

9.2 Поиск исполняемых файлов в /usr/bin
Каталог /usr/bin содержит пользовательские команды и утилиты. Найдите все исполняемые файлы, начинающиеся с "sys" в /usr/bin.

```sh
find /usr/bin -type f -name "sys*" -executable
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /usr/bin -type f -name "sys*" -executable
/usr/bin/systemctl
/usr/bin/systemd-analyze
/usr/bin/systemd-ask-password
/usr/bin/systemd-cat
/usr/bin/systemd-cgls
/usr/bin/systemd-cgtop
/usr/bin/systemd-delta
/usr/bin/systemd-detect-virt
/usr/bin/systemd-escape
/usr/bin/systemd-id128
/usr/bin/systemd-inhibit
/usr/bin/systemd-machine-id-setup
/usr/bin/systemd-mount
/usr/bin/systemd-notify
/usr/bin/systemd-path
/usr/bin/systemd-run
/usr/bin/systemd-socket-activate
/usr/bin/systemd-stdio-bridge
/usr/bin/systemd-sysusers
/usr/bin/systemd-tmpfiles
/usr/bin/systemd-tty-ask-password-agent
/usr/bin/systemd-umount
...
```

### 9.3 Поиск лог-файлов в /var/log
Каталог /var/log предназначен для хранения системных журналов. Найдите все файлы в /var/log, измененные за последние 7 дней и имеющие размер более 1 МБ.

```sh
sudo find /var/log -type f -mtime -7 -size +1M
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sudo find /var/log -type f -mtime -7 -size +1M
/var/log/messages
/var/log/audit/audit.log
```

---

### 10. Практические сценарии администрирования

10.1 Поиск и удаление старых временных файлов
Найдите и удалите файлы в каталоге ~/lab_search/temp, которые не изменялись более 30 дней. Это типичная задача очистки временных каталогов.

```sh
find ~/lab_search/temp -type f -mtime +30 -exec rm -v {} \;
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search/temp -type f -mtime +30 -exec rm -v {} \;
[student@lab ~]$
```

10.2 Поиск больших файлов для анализа дискового пространства
Найдите топ-5 самых больших файлов в домашнем каталоге. Это помогает выявить файлы, занимающие много места.

```sh
find ~/lab_search -type f -exec du -h {} \; | sort -rh | head -5
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search -type f -exec du -h {} \; | sort -rh | head -5
50M     /home/student/lab_search/data/large_file.dat
5.0M    /home/student/lab_search/data/medium_file.dat
12K     /home/student/lab_search/data/small_file.dat
4.0K    /home/student/lab_search/data/db.conf
4.0K    /home/student/lab_search/data/app.conf
```

10.3 Поиск и архивация лог-файлов
Найдите все .log файлы старше 7 дней и создайте из них архив для долгосрочного хранения.

```sh
find ~/lab_search/logs -type f -name "*.log" -mtime +7 -exec tar -czf ~/lab_search/old_logs_$(date +%Y%m%d).tar.gz {} +
ls -lh ~/lab_search/old_logs_*.tar.gz
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find ~/lab_search/logs -type f -name "*.log" -mtime +7 -exec tar -czf ~/lab_search/old_logs_$(date +%Y%m%d).tar.gz {} +
[student@lab ~]$ ls -lh ~/lab_search/old_logs_*.tar.gz
-rw-r--r--. 1 student student 156 Feb  2 10:45 /home/student/lab_search/old_logs_20260202.tar.gz
```

---

### 11. Поиск в системных каталогах FHS

11.1 Поиск библиотек в /usr/lib
Найдите все разделяемые библиотеки (.so файлы) в каталоге /usr/lib64, связанные с SSL.

```sh
find /usr/lib64 -type f -name "*ssl*.so*" 2>/dev/null
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /usr/lib64 -type f -name "*ssl*.so*" 2>/dev/null
/usr/lib64/libssl.so.3
/usr/lib64/libssl3.so
/usr/lib64/engines-3/afalg.so
/usr/lib64/engines-3/capi.so
/usr/lib64/engines-3/loader_attic.so
/usr/lib64/engines-3/padlock.so
...
```

11.2 Поиск документации в /usr/share/doc
Найдите всю документацию по пакету bash в каталоге /usr/share/doc.

```sh
find /usr/share/doc -type d -name "bash*"
find /usr/share/doc/bash* -type f 2>/dev/null | head -10
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /usr/share/doc -type d -name "bash*"
/usr/share/doc/bash
[student@lab ~]$ find /usr/share/doc/bash* -type f 2>/dev/null | head -10
/usr/share/doc/bash/CHANGES
/usr/share/doc/bash/COMPAT
/usr/share/doc/bash/FAQ
/usr/share/doc/bash/INTRO
/usr/share/doc/bash/NEWS
/usr/share/doc/bash/NOTES
/usr/share/doc/bash/POSIX
/usr/share/doc/bash/RBASH
/usr/share/doc/bash/README
```

11.3 Поиск устройств в /dev
Найдите все блочные устройства в каталоге /dev. Согласно FHS, /dev содержит файлы устройств.

```sh
find /dev -type b 2>/dev/null | head -10
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /dev -type b 2>/dev/null | head -10
/dev/sda
/dev/sda1
/dev/sda2
/dev/sr0
/dev/dm-0
/dev/dm-1
```

---

### Контрольные вопросы

1. В чем разница между командами `find` и `locate`? Когда следует использовать каждую из них?
2. Что означает опция `-exec` в команде `find` и чем отличается `\;` от `+` в конце команды?
3. Какие каталоги согласно FHS используются для хранения конфигурационных файлов, исполняемых программ и логов?
4. Объясните разницу между `-perm 644` и `-perm -644` в команде `find`.
5. Почему после создания нового файла команда `locate` может его не найти?
6. Какая разница между опциями `-mtime`, `-atime` и `-ctime` в команде `find`?
7. Что означают единицы измерения размера в команде `find`: k, M, G?
8. Зачем может потребоваться использовать `2>/dev/null` при выполнении команды `find`?

---

### Заключение

В данной практической работе вы изучили:

- Основные возможности команды `find` для поиска файлов по различным критериям
- Поиск файлов по размеру, дате модификации и правам доступа
- Выполнение действий над найденными файлами с помощью `-exec`
- Работу с командой `locate` и обновление её базы данных
- Использование команд `which` и `type` для определения расположения программ
- Структуру файловой системы Linux (FHS) и назначение основных каталогов
- Практические сценарии администрирования: очистку старых файлов, поиск больших файлов, архивацию логов

Эти навыки являются фундаментальными для работы системного администратора Linux и будут использоваться вами ежедневно при обслуживании серверов и рабочих станций.

---

### Вопросы для самопроверки

1. Представьте, что программе необходимо создать одноразовый временный файл, который больше никогда не понадобится после закрытия программы. В каком каталоге будет правильно создать этот файл?
<details>
    <summary>Вариант ответа</summary>
    
Поскольку после завершения работы программы файл нам не нужен, правильным каталогом будет **/tmp**.

</details>
<br>


2. Какой временный каталог должен быть очищен в процессе загрузки?
<details>
    <summary>Вариант ответа</summary>
Это каталог **/run** или, в некоторых системах, **/var/run**.
</details>
<br>


3. Какую переменную необходимо добавить в файл **/etc/updatedb.conf**, чтобы `updatedb` игнорировал файловые системы **ntfs**?
<details>
    <summary>Вариант ответа</summary>
Это переменная `PRUNEFS=`, за которой следует тип файловой системы: `PRUNEFS=ntfs`
</details>
<br>

4. Системный администратор хочет смонтировать внутренний диск **/dev/sdc1**. Согласно FHS, в каком каталоге должен быть смонтирован этот диск?
<details>
    <summary>Вариант ответа</summary>
На практике диск может быть смонтирован в любом месте. Однако FHS рекомендует выполнять временное монтирование в каталоге **/mnt**
</details>
<br>


5. Предположим, что пользователи **Carol** и **john** входят в группу **mkt**. Найдите в домашнем каталоге Джона все файлы, которые также доступны для чтения Кэрол.

<details>
    <summary>Вариант ответа</summary>   
Учитывая, что они входят в одну группу, нам нужен хотя бы **r (4)** в групповых разрешениях, а остальные нас не волнуют. Итак:

```sh
find /home/john -perm -040
```
</details>
<br>

6.  Если ограничить поиск файловыми системами ext4, то в каталоге **/mnt** будут найдены все файлы, которые имеют как минимум права на выполнение для данной группы, доступны для чтения текущему пользователю и у которых за последние 2 часа был изменен какой-либо атрибут.
<details>
    <summary>Вариант ответа</summary> 
Используйте параметр `-fstype` в команде `find`, чтобы ограничить поиск файловыми системами определенных типов. Файл, читаемый текущим пользователем, будет иметь не менее 4 в первом разряде разрешений, а исполняемый группой - не менее 1 во втором разряде. Поскольку нам не важны разрешения для других, мы можем использовать 0 для третьего разряда. Для фильтрации последних изменений атрибутов используйте параметр `-cmin N`, помня, что `N` указывается в минутах. Таким образом:

```sh
find /mnt -fstype ext4 -perm -410 -cmin -120
```
</details>
<br>

7. Как найти все файлы в домашнем каталоге пользователя **student**, которые были изменены в течение последних 7 дней, принадлежат группе **developers** и имеют размер менее 500 Кбайт?
<details>
    <summary>Вариант ответа</summary> 
Используйте команду find:

```sh
find /home/student -type f -mtime -7 -group developers -size -500k
```
Где:
- /home/student — домашний каталог пользователя student
- -type f — искать только файлы
- -mtime -7 — изменены за последние 7 дней
- -group developers — принадлежат группе developers
- -size -500k — размер менее 500 Кбайт

</details>
<br>