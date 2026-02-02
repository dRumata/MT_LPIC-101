## Практическая работа 10. 
## Использование фильтров при работе с текстовым потоком.

> Соответствие LPI101: (103.2 Process text streams using filters)

---
## Цель работы
Изучить команды обработки текстовых данных и потоков, которые являются основными инструментами в повседневной работе Linux-администратора для анализа логов, конфигурационных файлов и системной информации.

---

### Практические задания

---

### 1. Работа с командой wc

1.1 Подсчет количества строк в файле логов
Определите количество строк в системном журнале аутентификации. Используйте команду wc с ключом -l.

```sh
wc -l /var/log/secure
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ wc -l /var/log/secure
2847 /var/log/secure
```

1.2 Подсчет количества слов и символов в файле
Получите полную статистику по файлу /etc/passwd: количество строк, слов и символов.

```sh
wc /etc/passwd
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ wc /etc/passwd
  42  87 2301 /etc/passwd
```

1.3 Подсчет количества установленных пакетов
Подсчитайте общее количество установленных пакетов в системе.

```sh
rpm -qa | wc -l
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ rpm -qa | wc -l
487
```

---

### 2. Работа с командой sort

2.1 Сортировка списка пользователей
Отобразите отсортированный по алфавиту список всех пользователей системы из файла /etc/passwd.

```sh
cut -d: -f1 /etc/passwd | sort
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cut -d: -f1 /etc/passwd | sort
adm
bin
daemon
ftp
games
halt
nobody
operator
root
student
sync
systemd-network
```

2.2 Сортировка в обратном порядке
Выведите список пользователей в обратном алфавитном порядке, используя ключ -r.

```sh
cut -d: -f1 /etc/passwd | sort -r
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cut -d: -f1 /etc/passwd | sort -r
systemd-network
sync
student
root
operator
nobody
halt
games
ftp
daemon
bin
adm
```

2.3 Числовая сортировка по UID
Отсортируйте пользователей по числовому значению UID (третье поле в /etc/passwd).

```sh
sort -t: -k3 -n /etc/passwd | head -5
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sort -t: -k3 -n /etc/passwd | head -5
root:x:0:0:root:/root:/bin/bash
bin:x:1:1:bin:/bin:/sbin/nologin
daemon:x:2:2:daemon:/sbin:/sbin/nologin
adm:x:3:4:adm:/var/adm:/sbin/nologin
lp:x:4:7:lp:/var/spool/lpd:/sbin/nologin
```

---

### 3. Работа с командой cut

3.1 Извлечение имен пользователей
Извлеките только первое поле (имена пользователей) из файла /etc/passwd, используя двоеточие как разделитель.

```sh
cut -d: -f1 /etc/passwd | head -5
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cut -d: -f1 /etc/passwd | head -5
root
bin
daemon
adm
lp
```

3.2 Извлечение нескольких полей
Выведите имя пользователя, UID и домашний каталог (поля 1, 3 и 6) из файла /etc/passwd.

```sh
cut -d: -f1,3,6 /etc/passwd | head -5
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cut -d: -f1,3,6 /etc/passwd | head -5
root:0:/root
bin:1:/bin
daemon:2:/sbin
adm:3:/var/adm
lp:4:/var/spool/lpd
```

3.3 Извлечение диапазона символов
Извлеките первые 20 символов из каждой строки файла /etc/os-release.

```sh
cut -c1-20 /etc/os-release
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cut -c1-20 /etc/os-release
NAME="Rocky Linux"
VERSION="9.7 (Blue O
ID="rocky"
ID_LIKE="rhel centos
VERSION_ID="9.7"
PLATFORM_ID="platfor
```

---

### 4. Работа с командой uniq

4.1 Удаление дубликатов из отсортированного списка
Создайте файл с повторяющимися строками, отсортируйте его и удалите дубликаты.

```sh
echo -e "error\nwarning\nerror\ninfo\nwarning\nerror" | sort | uniq
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ echo -e "error\nwarning\nerror\ninfo\nwarning\nerror" | sort | uniq
error
info
warning
```

4.2 Подсчет количества повторений
Подсчитайте, сколько раз встречается каждый тип оболочки в системе, используя ключ -c.

```sh
cut -d: -f7 /etc/passwd | sort | uniq -c
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cut -d: -f7 /etc/passwd | sort | uniq -c
      2 /bin/bash
      1 /bin/sync
     35 /sbin/nologin
      3 /usr/sbin/nologin
```

4.3 Вывод только повторяющихся строк
Найдите процессы, которые запущены более одного раза, анализируя имена процессов.

```sh
ps -eo comm | sort | uniq -d
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ps -eo comm | sort | uniq -d
agetty
kworker/0:1H
kworker/u4:0
systemd
```

---

### 5. Работа с командой tr

5.1 Замена символов в тексте
Преобразуйте все строчные буквы в прописные в файле /etc/hostname.

```sh
cat /etc/hostname | tr 'a-z' 'A-Z'
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cat /etc/hostname | tr 'a-z' 'A-Z'
LAB.LOCAL
```

5.2 Удаление символов
Удалите все двоеточия из вывода информации о пользователе root.

```sh
grep "^root" /etc/passwd | tr -d ':'
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ grep "^root" /etc/passwd | tr -d ':'
rootx00root/root/bin/bash
```

5.3 Замена повторяющихся пробелов
Замените все последовательности пробелов на один пробел в выводе команды df.

```sh
df -h | tr -s ' '
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ df -h | tr -s ' '
Filesystem Size Used Avail Use% Mounted on
devtmpfs 4.0M 0 4.0M 0% /dev
tmpfs 1.8G 0 1.8G 0% /dev/shm
tmpfs 724M 9.1M 715M 2% /run
/dev/vda1 20G 3.2G 17G 16% /
```

---

### 6. Работа с командой tee

6.1 Сохранение вывода в файл с одновременным отображением
Получите информацию о дисковом пространстве и одновременно сохраните её в файл disk_info.txt.

```sh
df -h | tee disk_info.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ df -h | tee disk_info.txt
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        4.0M     0  4.0M   0% /dev
tmpfs           1.8G     0  1.8G   0% /dev/shm
tmpfs           724M  9.1M  715M   2% /run
/dev/vda1        20G  3.2G   17G  16% /
```

6.2 Добавление вывода в существующий файл
Добавьте информацию о памяти к ранее созданному файлу, используя ключ -a.

```sh
free -h | tee -a disk_info.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ free -h | tee -a disk_info.txt
               total        used        free      shared  buff/cache   available
Mem:           1.8Gi       425Mi       1.1Gi        10Mi       382Mi       1.3Gi
Swap:          2.0Gi          0B       2.0Gi
```

6.3 Запись в несколько файлов одновременно
Сохраните список процессов одновременно в два разных файла.

```sh
ps aux | tee processes_full.txt processes_backup.txt | wc -l
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ps aux | tee processes_full.txt processes_backup.txt | wc -l
127
```

---

### 7. Работа с командой nl

7.1 Нумерация строк файла
Пронумеруйте строки файла /etc/hosts для удобного чтения.

```sh
nl /etc/hosts
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ nl /etc/hosts
     1	127.0.0.1   localhost localhost.localdomain localhost4
     2	::1         localhost localhost.localdomain localhost6
     3	192.168.1.10 lab.local lab
```

7.2 Нумерация с пользовательским форматом
Пронумеруйте строки файла /etc/fstab, используя формат с нулями в начале.

```sh
nl -n rz -w 3 /etc/fstab
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ nl -n rz -w 3 /etc/fstab
001	#
002	# /etc/fstab
003	# Created by anaconda
004	#
005	UUID=a1b2c3d4-e5f6  /     xfs     defaults  0 0
006	UUID=f6e5d4c3-b2a1  /boot xfs     defaults  0 0
```

---

### 8. Работа с командой xargs

8.1 Поиск и удаление файлов
Найдите все файлы .tmp в каталоге /tmp и выведите их с помощью xargs (без фактического удаления).

```sh
find /tmp -name "*.tmp" -type f 2>/dev/null | xargs -r ls -lh
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /tmp -name "*.tmp" -type f 2>/dev/null | xargs -r ls -lh
-rw-r--r--. 1 student student 1.2K Feb  1 10:23 /tmp/test.tmp
-rw-r--r--. 1 student student  256 Feb  1 09:15 /tmp/cache.tmp
```

8.2 Параллельное выполнение команд
Создайте несколько тестовых файлов, используя xargs для параллельного создания.

```sh
echo -e "file1.txt\nfile2.txt\nfile3.txt" | xargs -n 1 -P 3 touch
ls -lh file*.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ echo -e "file1.txt\nfile2.txt\nfile3.txt" | xargs -n 1 -P 3 touch
[student@lab ~]$ ls -lh file*.txt
-rw-r--r--. 1 student student 0 Feb  2 14:30 file1.txt
-rw-r--r--. 1 student student 0 Feb  2 14:30 file2.txt
-rw-r--r--. 1 student student 0 Feb  2 14:30 file3.txt
```

8.3 Обработка файлов с пробелами в именах
Найдите файлы конфигурации и безопасно обработайте их имена, даже если они содержат пробелы.

```sh
find /etc -maxdepth 1 -name "*.conf" -type f 2>/dev/null | xargs -I {} basename {}
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ find /etc -maxdepth 1 -name "*.conf" -type f 2>/dev/null | xargs -I {} basename {}
resolv.conf
nsswitch.conf
host.conf
rsyslog.conf
```

---

### 9. Работа с командой sed

9.1 Замена текста в файле
Замените слово "localhost" на "myserver" в копии файла /etc/hosts (без изменения оригинала).

```sh
sed 's/localhost/myserver/g' /etc/hosts | head -3
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sed 's/localhost/myserver/g' /etc/hosts | head -3
127.0.0.1   myserver myserver.localdomain myserver4
::1         myserver myserver.localdomain myserver6
192.168.1.10 lab.local lab
```

9.2 Удаление строк по шаблону
Удалите все пустые строки и комментарии из файла конфигурации sshd.

```sh
sed '/^$/d; /^#/d' /etc/ssh/sshd_config | head -10
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sed '/^$/d; /^#/d' /etc/ssh/sshd_config | head -10
Include /etc/ssh/sshd_config.d/*.conf
PermitRootLogin yes
AuthorizedKeysFile .ssh/authorized_keys
PasswordAuthentication yes
ChallengeResponseAuthentication no
UsePAM yes
X11Forwarding yes
PrintMotd no
AcceptEnv LANG LC_*
Subsystem sftp /usr/libexec/openssh/sftp-server
```

9.3 Вставка текста перед определенной строкой
Вставьте строку "# Security Settings" перед строкой с PermitRootLogin в конфигурации SSH.

```sh
sed '/PermitRootLogin/i # Security Settings' /etc/ssh/sshd_config | grep -A1 "Security Settings"
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sed '/PermitRootLogin/i # Security Settings' /etc/ssh/sshd_config | grep -A1 "Security Settings"
# Security Settings
PermitRootLogin yes
```

9.4 Замена текста только в определенных строках
Замените "yes" на "no" только в строках, содержащих "PasswordAuthentication".

```sh
sed '/PasswordAuthentication/s/yes/no/' /etc/ssh/sshd_config | grep PasswordAuthentication
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sed '/PasswordAuthentication/s/yes/no/' /etc/ssh/sshd_config | grep PasswordAuthentication
#PasswordAuthentication no
PasswordAuthentication no
```

9.5 Вывод только определенного диапазона строк
Выведите строки с 10 по 15 из файла /etc/passwd.

```sh
sed -n '10,15p' /etc/passwd
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sed -n '10,15p' /etc/passwd
operator:x:11:0:operator:/root:/sbin/nologin
games:x:12:100:games:/usr/games:/sbin/nologin
ftp:x:14:50:FTP User:/var/ftp:/sbin/nologin
nobody:x:65534:65534:Kernel Overflow User:/:/usr/sbin/nologin
systemd-network:x:192:192:systemd Network Management:/:/usr/sbin/nologin
dbus:x:81:81:System message bus:/:/sbin/nologin
```

9.6 Множественные замены с использованием нескольких выражений
Выполните несколько замен одновременно: замените "root" на "admin" и "/bin/bash" на "/bin/zsh".

```sh
sed -e 's/root/admin/g' -e 's/\/bin\/bash/\/bin\/zsh/g' /etc/passwd | head -1
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sed -e 's/root/admin/g' -e 's/\/bin\/bash/\/bin\/zsh/g' /etc/passwd | head -1
admin:x:0:0:admin:/admin:/bin/zsh
```

---

### 10. Работа с командой awk

10.1 Вывод конкретных полей из файла
Выведите имена пользователей и их домашние каталоги из файла /etc/passwd.

```sh
awk -F: '{print $1, $6}' /etc/passwd | head -5
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ awk -F: '{print $1, $6}' /etc/passwd | head -5
root /root
bin /bin
daemon /sbin
adm /var/adm
lp /var/spool/lpd
```

10.2 Фильтрация строк по условию
Выведите только пользователей с UID больше 1000.

```sh
awk -F: '$3 > 1000 {print $1, "UID:", $3}' /etc/passwd
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ awk -F: '$3 > 1000 {print $1, "UID:", $3}' /etc/passwd
student UID: 1000
nobody UID: 65534
```

10.3 Подсчет и суммирование данных
Подсчитайте общее количество процессов и суммируйте использование памяти.

```sh
ps aux | awk 'NR>1 {sum+=$4; count++} END {print "Processes:", count, "Avg MEM%:", sum/count}'
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ps aux | awk 'NR>1 {sum+=$4; count++} END {print "Processes:", count, "Avg MEM%:", sum/count}'
Processes: 126 Avg MEM%: 0.793651
```

10.4 Форматированный вывод с использованием printf
Создайте отформатированную таблицу пользователей с выравниванием столбцов.

```sh
awk -F: 'BEGIN {printf "%-15s %-10s %-20s\n", "Username", "UID", "Home Directory"} {printf "%-15s %-10s %-20s\n", $1, $3, $6}' /etc/passwd | head -6
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ awk -F: 'BEGIN {printf "%-15s %-10s %-20s\n", "Username", "UID", "Home Directory"} {printf "%-15s %-10s %-20s\n", $1, $3, $6}' /etc/passwd | head -6
Username        UID        Home Directory      
root            0          /root               
bin             1          /bin                
daemon          2          /sbin               
adm             3          /var/adm            
lp              4          /var/spool/lpd
```

10.5 Анализ логов с подсчетом уникальных IP-адресов
Проанализируйте файл логов и подсчитайте количество обращений с каждого IP-адреса (создадим тестовый файл).

```sh
echo -e "192.168.1.1 GET /index.html\n192.168.1.2 POST /login\n192.168.1.1 GET /about\n192.168.1.3 GET /contact\n192.168.1.1 POST /form" > access.log
awk '{ip[$1]++} END {for (i in ip) print i, ip[i]}' access.log
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ echo -e "192.168.1.1 GET /index.html\n192.168.1.2 POST /login\n192.168.1.1 GET /about\n192.168.1.3 GET /contact\n192.168.1.1 POST /form" > access.log
[student@lab ~]$ awk '{ip[$1]++} END {for (i in ip) print i, ip[i]}' access.log
192.168.1.1 3
192.168.1.2 1
192.168.1.3 1
```

10.6 Вычисление использования дискового пространства
Проанализируйте вывод команды df и выведите файловые системы, использующие более 10% дискового пространства.

```sh
df -h | awk 'NR>1 {gsub("%","",$5); if ($5 > 10) print $6, "used", $5"%", "of", $2}'
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ df -h | awk 'NR>1 {gsub("%","",$5); if ($5 > 10) print $6, "used", $5"%", "of", $2}'
/ used 16% of 20G
```

---

### Практическое задание для самостоятельной работы

Выполните комплексную задачу, используя несколько изученных команд:

**Задача**: Проанализируйте файл /etc/passwd и создайте отчет, который содержит:
1. Общее количество пользователей
2. Количество пользователей с shell /bin/bash
3. Список пользователей с UID > 1000, отсортированный по UID
4. Сохраните результат в файл report.txt

**Решение**:

```sh
{
  echo "=== System Users Report ==="
  echo ""
  echo "Total users: $(wc -l < /etc/passwd)"
  echo "Users with /bin/bash: $(grep '/bin/bash$' /etc/passwd | wc -l)"
  echo ""
  echo "Users with UID > 1000:"
  awk -F: '$3 > 1000 {print $1, $3}' /etc/passwd | sort -k2 -n | nl
} | tee report.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ {
>   echo "=== System Users Report ==="
>   echo ""
>   echo "Total users: $(wc -l < /etc/passwd)"
>   echo "Users with /bin/bash: $(grep '/bin/bash$' /etc/passwd | wc -l)"
>   echo ""
>   echo "Users with UID > 1000:"
>   awk -F: '$3 > 1000 {print $1, $3}' /etc/passwd | sort -k2 -n | nl
> } | tee report.txt
=== System Users Report ===

Total users: 42
Users with /bin/bash: 2

Users with UID > 1000:
     1	student 1000
     2	nobody 65534
```

---

### Контрольные вопросы

1. В чем разница между командами `sort` и `uniq`? Почему `uniq` обычно используется после `sort`?
2. Как с помощью `cut` извлечь несколько полей из файла с разделителем-табуляцией?
3. Чем отличается `sed` от `awk` при обработке текста?
4. Для чего используется команда `tee` и чем она отличается от простого перенаправления `>`?
5. Как с помощью `xargs` обработать файлы, имена которых содержат пробелы?
6. Приведите пример использования `awk` для подсчета суммы значений в столбце.

---

### Заключение

В данной практической работе вы изучили мощные инструменты для обработки текстовых данных:
- **wc** — подсчет строк, слов и символов
- **sort** — сортировка данных
- **cut** — извлечение полей и символов
- **uniq** — удаление дубликатов
- **tr** — замена и удаление символов
- **tee** — дублирование вывода
- **nl** — нумерация строк
- **xargs** — построение и выполнение команд
- **sed** — потоковый редактор текста
- **awk** — язык обработки и анализа текста

Эти команды являются основой для автоматизации задач администрирования, анализа логов и обработки конфигурационных файлов. Владение ими значительно повышает эффективность работы Linux-администратора.