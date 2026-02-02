## Практическая работа 5. 
## Создание и изменение жестких и символических ссылок.

> Соответствие LPI101: (104.6 Create and change hard and symbolic links)

---

### Цель работы
Изучить принципы работы с жесткими и символическими ссылками, понять различия между ними и научиться применять их для решения типичных административных задач.


---
### Практические задания
---

### Подготовка к выполнению работы

Создайте рабочий каталог и тестовые файлы для выполнения практических заданий.

```sh
mkdir -p ~/lab_links
cd ~/lab_links
```

Создайте несколько тестовых файлов:

```sh
echo "This is the original configuration file" > config.txt
echo "Production database connection string: db.prod.local:5432" > db_config.txt
dd if=/dev/zero of=largefile.dat bs=1M count=10 2>/dev/null
echo "#!/bin/bash" > backup_script.sh
echo "echo 'Running backup...'" >> backup_script.sh
chmod +x backup_script.sh
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir -p ~/lab_links
[student@lab ~]$ cd ~/lab_links
[student@lab lab_links]$ echo "This is the original configuration file" > config.txt
[student@lab lab_links]$ echo "Production database connection string: db.prod.local:5432" > db_config.txt
[student@lab lab_links]$ dd if=/dev/zero of=largefile.dat bs=1M count=10 2>/dev/null
[student@lab lab_links]$ echo "#!/bin/bash" > backup_script.sh
[student@lab lab_links]$ echo "echo 'Running backup...'" >> backup_script.sh
[student@lab lab_links]$ chmod +x backup_script.sh
```

---

### 1. Создание и работа с жесткими ссылками

1.1 Создание жесткой ссылки на конфигурационный файл

В реальной практике администраторы часто создают жесткие ссылки для критически важных конфигурационных файлов, чтобы предотвратить случайную потерю данных. Создайте жесткую ссылку на файл config.txt.

```sh
ln config.txt config_backup.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ln config.txt config_backup.txt
```

1.2 Проверка создания жесткой ссылки

Убедитесь, что жесткая ссылка создана, используя команду ls с ключом -li для отображения номеров inode.

```sh
ls -li config.txt config_backup.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ls -li config.txt config_backup.txt
1234567 -rw-rw-r--. 2 student student 41 Feb 02 10:15 config_backup.txt
1234567 -rw-rw-r--. 2 student student 41 Feb 02 10:15 config.txt
```

Обратите внимание: оба файла имеют одинаковый номер inode (1234567) и счетчик жестких ссылок равен 2.

1.3 Проверка целостности данных при удалении оригинала

Удалите оригинальный файл и убедитесь, что данные остаются доступными через жесткую ссылку.

```sh
rm config.txt
cat config_backup.txt
ls -li config_backup.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ rm config.txt
[student@lab lab_links]$ cat config_backup.txt
This is the original configuration file
[student@lab lab_links]$ ls -li config_backup.txt
1234567 -rw-rw-r--. 1 student student 41 Feb 02 10:15 config_backup.txt
```

Обратите внимание: счетчик жестких ссылок уменьшился до 1, но данные остались доступными.

---

### 2. Создание и работа с символическими ссылками

2.1 Создание символической ссылки на файл конфигурации базы данных

Символические ссылки часто используются для создания удобных путей к конфигурационным файлам. Создайте символическую ссылку на файл db_config.txt.

```sh
ln -s db_config.txt database_config
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ln -s db_config.txt database_config
```

2.2 Проверка создания символической ссылки

Проверьте, что символическая ссылка создана корректно, используя команду ls с ключом -l.

```sh
ls -l database_config
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ls -l database_config
lrwxrwxrwx. 1 student student 13 Feb 02 10:20 database_config -> db_config.txt
```

Обратите внимание на первый символ 'l' (link) и стрелку, указывающую на целевой файл.

2.3 Чтение содержимого через символическую ссылку

Убедитесь, что содержимое файла доступно через символическую ссылку.

```sh
cat database_config
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ cat database_config
Production database connection string: db.prod.local:5432
```

---

### 3. Практический сценарий — организация структуры логов

3.1 Подготовка структуры каталогов для логов

Администраторы часто используют символические ссылки для организации логов. Создайте структуру каталогов для хранения логов разных приложений.

```sh
mkdir -p ~/logs/app1 ~/logs/app2 ~/current_logs
echo "App1 log entry: System started" > ~/logs/app1/app.log
echo "App2 log entry: Database connected" > ~/logs/app2/app.log
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ mkdir -p ~/logs/app1 ~/logs/app2 ~/current_logs
[student@lab lab_links]$ echo "App1 log entry: System started" > ~/logs/app1/app.log
[student@lab lab_links]$ echo "App2 log entry: Database connected" > ~/logs/app2/app.log
```

3.2 Создание символических ссылок на текущие логи

Создайте символические ссылки в каталоге current_logs для быстрого доступа к актуальным логам всех приложений.

```sh
ln -s ~/logs/app1/app.log ~/current_logs/app1_current.log
ln -s ~/logs/app2/app.log ~/current_logs/app2_current.log
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ln -s ~/logs/app1/app.log ~/current_logs/app1_current.log
[student@lab lab_links]$ ln -s ~/logs/app2/app.log ~/current_logs/app2_current.log
```

3.3 Проверка работы структуры логов

Проверьте, что все логи доступны из одного каталога через символические ссылки.

```sh
ls -l ~/current_logs/
cat ~/current_logs/app1_current.log
cat ~/current_logs/app2_current.log
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ls -l ~/current_logs/
total 0
lrwxrwxrwx. 1 student student 29 Feb 02 10:25 app1_current.log -> /home/student/logs/app1/app.log
lrwxrwxrwx. 1 student student 29 Feb 02 10:25 app2_current.log -> /home/student/logs/app2/app.log
[student@lab lab_links]$ cat ~/current_logs/app1_current.log
App1 log entry: System started
[student@lab lab_links]$ cat ~/current_logs/app2_current.log
App2 log entry: Database connected
```

---

### 4. Практический сценарий — управление версиями конфигурации

4.1 Создание версионированных конфигурационных файлов

Администраторы используют символические ссылки для управления версиями конфигураций. Создайте несколько версий конфигурационного файла веб-сервера.

```sh
mkdir -p ~/web_configs
echo "ServerName: prod-v1.local" > ~/web_configs/nginx_v1.conf
echo "Port: 80" >> ~/web_configs/nginx_v1.conf
echo "ServerName: prod-v2.local" > ~/web_configs/nginx_v2.conf
echo "Port: 8080" >> ~/web_configs/nginx_v2.conf
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ mkdir -p ~/web_configs
[student@lab lab_links]$ echo "ServerName: prod-v1.local" > ~/web_configs/nginx_v1.conf
[student@lab lab_links]$ echo "Port: 80" >> ~/web_configs/nginx_v1.conf
[student@lab lab_links]$ echo "ServerName: prod-v2.local" > ~/web_configs/nginx_v2.conf
[student@lab lab_links]$ echo "Port: 8080" >> ~/web_configs/nginx_v2.conf
```

4.2 Создание символической ссылки на активную конфигурацию

Создайте символическую ссылку nginx.conf, указывающую на текущую активную версию конфигурации.

```sh
ln -s ~/web_configs/nginx_v1.conf ~/web_configs/nginx.conf
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ln -s ~/web_configs/nginx_v1.conf ~/web_configs/nginx.conf
```

4.3 Переключение между версиями конфигурации

Смоделируйте обновление конфигурации, переключив символическую ссылку на новую версию.

```sh
cat ~/web_configs/nginx.conf
rm ~/web_configs/nginx.conf
ln -s ~/web_configs/nginx_v2.conf ~/web_configs/nginx.conf
cat ~/web_configs/nginx.conf
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ cat ~/web_configs/nginx.conf
ServerName: prod-v1.local
Port: 80
[student@lab lab_links]$ rm ~/web_configs/nginx.conf
[student@lab lab_links]$ ln -s ~/web_configs/nginx_v2.conf ~/web_configs/nginx.conf
[student@lab lab_links]$ cat ~/web_configs/nginx.conf
ServerName: prod-v2.local
Port: 8080
```

---

### 5. Работа с системными файлами

5.1 Создание символической ссылки на системный лог-файл

Создайте символическую ссылку на системный файл логов для удобного мониторинга (требуются права на чтение).

```sh
ln -s /var/log/messages ~/system_messages.log
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ln -s /var/log/messages ~/system_messages.log
```

5.2 Чтение системных логов через символическую ссылку

Просмотрите последние строки системного лога через созданную символическую ссылку.

```sh
tail -n 5 ~/system_messages.log
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ tail -n 5 ~/system_messages.log
Feb  2 09:15:23 lab systemd[1]: Started Session 42 of user student.
Feb  2 09:20:45 lab systemd[1]: Stopping User Manager for UID 1000...
Feb  2 09:21:03 lab kernel: CPU0: Package temperature above threshold
Feb  2 09:25:17 lab NetworkManager[845]: <info> device (eth0): state change: activated
Feb  2 09:30:42 lab sshd[2341]: Accepted password for student from 192.168.1.100
```

5.3 Создание ссылки на каталог с конфигурацией

Создайте символическую ссылку на системный каталог с конфигурационными файлами для быстрого доступа.

```sh
ln -s /etc ~/etc_link
ls -ld ~/etc_link
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ ln -s /etc ~/etc_link
[student@lab lab_links]$ ls -ld ~/etc_link
lrwxrwxrwx. 1 student student 4 Feb 02 10:35 /home/student/etc_link -> /etc
```

---

### 6. Обнаружение и исправление битых символических ссылок

6.1 Создание символической ссылки и удаление целевого файла

Создайте ситуацию с "битой" ссылкой, удалив файл, на который указывает символическая ссылка.

```sh
echo "Temporary file" > temp_file.txt
ln -s temp_file.txt temp_link
ls -l temp_link
rm temp_file.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ echo "Temporary file" > temp_file.txt
[student@lab lab_links]$ ln -s temp_file.txt temp_link
[student@lab lab_links]$ ls -l temp_link
lrwxrwxrwx. 1 student student 13 Feb 02 10:40 temp_link -> temp_file.txt
[student@lab lab_links]$ rm temp_file.txt
```

6.2 Обнаружение битой символической ссылки

Попробуйте прочитать содержимое через битую ссылку и проверьте её статус.

```sh
cat temp_link
ls -l temp_link
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ cat temp_link
cat: temp_link: No such file or directory
[student@lab lab_links]$ ls -l temp_link
lrwxrwxrwx. 1 student student 13 Feb 02 10:40 temp_link -> temp_file.txt
```

Обратите внимание: символическая ссылка существует, но указывает на несуществующий файл.

6.3 Поиск всех битых символических ссылок в каталоге

Используйте команду find для поиска всех битых символических ссылок в текущем каталоге.

```sh
find ~/lab_links -type l -xtype l
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ find ~/lab_links -type l -xtype l
/home/student/lab_links/temp_link
```

---

### 7. Сравнение поведения жестких и символических ссылок

7.1 Создание файла с обоими типами ссылок

Создайте один файл и два типа ссылок на него для сравнения.

```sh
echo "Important data" > original.txt
ln original.txt hard_link.txt
ln -s original.txt soft_link.txt
ls -li original.txt hard_link.txt soft_link.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ echo "Important data" > original.txt
[student@lab lab_links]$ ln original.txt hard_link.txt
[student@lab lab_links]$ ln -s original.txt soft_link.txt
[student@lab lab_links]$ ls -li original.txt hard_link.txt soft_link.txt
2345678 -rw-rw-r--. 2 student student 15 Feb 02 10:45 hard_link.txt
2345678 -rw-rw-r--. 2 student student 15 Feb 02 10:45 original.txt
2345679 lrwxrwxrwx. 1 student student 12 Feb 02 10:45 soft_link.txt -> original.txt
```

7.2 Удаление оригинального файла и проверка ссылок

Удалите оригинальный файл и проверьте доступность данных через оба типа ссылок.

```sh
rm original.txt
cat hard_link.txt
cat soft_link.txt
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ rm original.txt
[student@lab lab_links]$ cat hard_link.txt
Important data
[student@lab lab_links]$ cat soft_link.txt
cat: soft_link.txt: No such file or directory
```

7.3 Проверка размера и использования дискового пространства

Создайте большой файл и сравните использование места жесткой и символической ссылками.

```sh
dd if=/dev/zero of=bigfile.dat bs=1M count=50 2>/dev/null
ln bigfile.dat bigfile_hard.dat
ln -s bigfile.dat bigfile_soft.dat
ls -lh bigfile.dat bigfile_hard.dat bigfile_soft.dat
du -sh bigfile.dat bigfile_hard.dat bigfile_soft.dat
```

Ожидаемый вывод терминала:

```sh
[student@lab lab_links]$ dd if=/dev/zero of=bigfile.dat bs=1M count=50 2>/dev/null
[student@lab lab_links]$ ln bigfile.dat bigfile_hard.dat
[student@lab lab_links]$ ln -s bigfile.dat bigfile_soft.dat
[student@lab lab_links]$ ls -lh bigfile.dat bigfile_hard.dat bigfile_soft.dat
-rw-rw-r--. 2 student student 50M Feb 02 10:50 bigfile.dat
-rw-rw-r--. 2 student student 50M Feb 02 10:50 bigfile_hard.dat
lrwxrwxrwx. 1 student student  11 Feb 02 10:50 bigfile_soft.dat -> bigfile.dat
[student@lab lab_links]$ du -sh bigfile.dat bigfile_hard.dat bigfile_soft.dat
50M	bigfile.dat
0	bigfile_hard.dat
0	bigfile_soft.dat
```

Обратите внимание: жесткая ссылка не занимает дополнительного места, так как указывает на те же блоки данных.

---

### Контрольные вопросы

1. В чем основное различие между жесткими и символическими ссылками?
2. Почему нельзя создать жесткую ссылку на каталог?
3. Что произойдет с жесткой ссылкой, если удалить оригинальный файл?
4. Что произойдет с символической ссылкой, если удалить оригинальный файл?
5. Можно ли создать символическую ссылку на файл, находящийся на другой файловой системе?
6. Как найти все файлы с одинаковым inode (все жесткие ссылки на один файл)?
7. В каких практических случаях лучше использовать жесткие ссылки, а в каких — символические?

---

### Практические рекомендации для администраторов

**Используйте жесткие ссылки когда:**
- Необходимо защитить критические данные от случайного удаления
- Нужно создать резервную копию файла без дублирования данных на диске
- Работаете в пределах одной файловой системы

**Используйте символические ссылки когда:**
- Необходимо создать ссылку на каталог
- Нужно связать файлы между разными файловыми системами
- Требуется гибкое управление версиями конфигурации
- Важна визуальная индикация того, что это ссылка, а не оригинальный файл

---

### Заключение

В данной практической работе вы изучили:
- Создание жестких ссылок с помощью команды `ln`
- Создание символических ссылок с помощью команды `ln -s`
- Различия в поведении жестких и символических ссылок
- Практические сценарии использования ссылок в работе системного администратора
- Методы обнаружения и исправления битых символических ссылок

Понимание работы с ссылками является важной частью администрирования Linux-систем и позволяет эффективно организовывать файловую структуру, управлять конфигурациями и оптимизировать использование дискового пространства.

---
### Вопросы для самопроверки

1. Каким параметром `chmod` в символьном режиме можно разрешить "липкий бит" для каталога?
<details>
    <summary>Вариант ответа</summary>
    
Символом "липкого" бита в символьном режиме является `t`. Поскольку мы хотим включить (добавить) это разрешение для каталога, параметр должен быть `+t`.

</details>
<br>

2. Рассмотрим следующие файлы:
```console
-rw-r--r-- 1 carol carol 19 Jun 24 11:12 clients.txt
lrwxrwxrwx 1 carol carol 11 Jun 24 11:13 partners.txt -> clients.txt
```

Каковы разрешения доступа к файлу **partners.txt**? Почему?
<details>
    <summary>Вариант ответа</summary>
Разрешения доступа для **partners.txt** - `rw-r-r--`, поскольку ссылки всегда наследуют те же разрешения доступа, что и цель.
</details>
<br>

3. Объясните разницу между жесткой ссылкой на файл и копией этого файла.
<details>
    <summary>Вариант ответа</summary>
Жесткая ссылка - это просто другое название файла. Несмотря на то, что она выглядит как дубликат оригинального файла, для всех целей и ссылка, и оригинал - одно и то же, поскольку они указывают на одни и те же данные на диске. Изменения, внесенные в содержимое ссылки, будут отражены на оригинале, и наоборот. Копия - это совершенно независимая сущность, занимающая другое место на диске. Изменения, внесенные в копию, не отразятся на оригинале, и наоборот.
</details>
<br>

4. Представьте, что к системе подключен флэш-накопитель, смонтированный в каталоге **/media/youruser/FlashA**. Вы хотите создать в своем домашнем каталоге ссылку **schematics.pdf**, указывающую на файл **esquema.pdf** в корне флэш-накопителя. Для этого вводите команду:

```sh
$ ln /media/youruser/FlashA/esquema.pdf ~/schematics.pdf
```
Что могло бы произойти? Почему?
<details>
    <summary>Вариант ответа</summary>
Команда завершится неудачей. Сообщение об ошибке будет иметь вид 
```console
Invalid cross-device link
```
и причина будет понятна: жесткие ссылки не могут указывать на цель в другом разделе или устройстве. Единственный способ создать такую ссылку - использовать символическую или мягкую ссылку, добавив к команде `ln` параметр `-s`.
</details>
<br>


5. Рассмотрим следующий вывод команды `ls -lah`:

```sh
$ ls -lah

total 3,1M
drwxr-xr-x 2 carol carol 4,0K jun 17 17:27 .
drwxr-xr-x 5 carol carol 4,0K jun 17 17:29 ..
-rw-rw-r-- 1 carol carol 2,8M jun 17 15:45 compressed.zip
-rw-r--r-- 4 carol carol 77K jun 17 17:25 document.txt
-rw-rw-r-- 1 carol carol 216K jun 17 17:25 image.png
-rw-r--r-- 4 carol carol 77K jun 17 17:25 text.txt
```

- Сколько ссылок указывает на файл **document.txt**?
<details>
    <summary>Вариант ответа</summary>
Каждый файл начинается с количества ссылок, равного `1`. Поскольку количество ссылок на этот файл равно `4`, на него указывают три ссылки.
</details>
<br>

- Это мягкие или жесткие ссылки?
<details>
    <summary>Вариант ответа</summary>
Это жесткие ссылки, так как мягкие ссылки не увеличивают количество ссылок на файл.
</details>
<br>

- Какой параметр следует передать программе `ls`, чтобы узнать, какой инод занимает каждый файл?
<details>
    <summary>Вариант ответа</summary>
Параметром является `-i`. Инод будет показан в качестве первого столбца в выводе `ls`, как показано ниже:

```sh
$ ls -lahi

total 3,1M
5388773 drwxr-xr-x 2 carol carol 4,0K jun 17 17:27 .
5245554 drwxr-xr-x 5 carol carol 4,0K jun 17 17:29 ..
5388840 -rw-rw-r-- 1 carol carol 2,8M jun 17 15:45 compressed.zip
5388833 -rw-r--r-- 4 carol carol 77K jun 17 17:25 document.txt
5388837 -rw-rw-r-- 1 carol carol 216K jun 17 17:25 image.png
5388833 -rw-r--r-- 4 carol carol 77K jun 17 17:25 text.txt
```
</details>
<br>

