## Практическая работа 3. 
## Базовое управление файлами.


> Соответствие LPI101: (103.3 Perform basic file management)

---
### Цель работы
Освоить базовые операции с файлами и каталогами, необходимые для ежедневной работы Linux-администратора: создание, копирование, перемещение, удаление объектов файловой системы и работу с архивами.

---
### Практические задания

---

### 1. Работа с командой touch

1.1 Создание пустого лог-файла

Вам необходимо создать пустой файл для логирования работы приложения. Создайте файл `app.log` в текущем каталоге.

```sh
touch app.log
ls -l app.log
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ touch app.log
[student@lab ~]$ ls -l app.log
-rw-rw-r--. 1 student student 0 Jan 30 10:15 app.log
```

1.2 Создание нескольких конфигурационных файлов

Создайте несколько пустых конфигурационных файлов для веб-сервера одной командой: `nginx.conf`, `ssl.conf`, `proxy.conf`.

```sh
touch nginx.conf ssl.conf proxy.conf
ls -l *.conf
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ touch nginx.conf ssl.conf proxy.conf
[student@lab ~]$ ls -l *.conf
-rw-rw-r--. 1 student student 0 Jan 30 10:16 nginx.conf
-rw-rw-r--. 1 student student 0 Jan 30 10:16 proxy.conf
-rw-rw-r--. 1 student student 0 Jan 30 10:16 ssl.conf
```

1.3 Обновление времени модификации файла

Обновите время последнего изменения существующего файла `app.log` без изменения его содержимого.

```sh
stat app.log | grep Modify
touch app.log
stat app.log | grep Modify
```
или

```sh
stat app.log | grep Изменён
touch app.log
stat app.log | grep Изменён
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ stat app.log | grep Modify
Modify: 2026-01-30 10:15:30.123456789 +0000
[student@lab ~]$ touch app.log
[student@lab ~]$ stat app.log | grep Modify
Modify: 2026-01-30 10:20:45.987654321 +0000
```

1.4 Используйте globbing-символ. Создайте три пустых файла
```sh
touch cne1222223.pdf cne12349.txt cne1234.pdf
```


---

### 2. Работа с командой mkdir

2.1 Создание каталога для логов
Создайте каталог `/home/student/logs` для хранения файлов журналов приложений.

```sh
mkdir logs
ls -ld logs
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir logs
[student@lab ~]$ ls -ld logs
drwxrwxr-x. 2 student student 6 Jan 30 10:25 logs
```

2.2 Создание вложенной структуры каталогов
Создайте структуру каталогов для проекта веб-приложения: `webapp/config/nginx` одной командой с использованием ключа `-p`.

```sh
mkdir -p webapp/config/nginx
tree webapp
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir -p webapp/config/nginx
[student@lab ~]$ tree webapp
webapp
└── config
    └── nginx

2 directories, 0 files
```

2.3 Создание нескольких каталогов для разных окружений
Создайте каталоги для различных окружений разработки: `environments/dev`, `environments/staging`, `environments/production`.

```sh
mkdir -p environments/{dev,staging,production}
ls -l environments/
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir -p environments/{dev,staging,production}
[student@lab ~]$ ls -l environments/
total 0
drwxrwxr-x. 2 student student 6 Jan 30 10:30 dev
drwxrwxr-x. 2 student student 6 Jan 30 10:30 production
drwxrwxr-x. 2 student student 6 Jan 30 10:30 staging
```

---

### 3. Работа с командой cp

3.1 Создание резервной копии конфигурационного файла
Перед внесением изменений в конфигурацию создайте резервную копию файла `nginx.conf` с расширением `.bak`.

```sh
cp nginx.conf nginx.conf.bak
ls -l nginx.conf*
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cp nginx.conf nginx.conf.bak
[student@lab ~]$ ls -l nginx.conf*
-rw-rw-r--. 1 student student 0 Jan 30 10:16 nginx.conf
-rw-rw-r--. 1 student student 0 Jan 30 10:35 nginx.conf.bak
```

3.2 Копирование файлов в каталог логов
Скопируйте все файлы с расширением `.log` в каталог `logs/`.

```sh
touch error.log access.log
cp *.log logs/
ls -l logs/
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ touch error.log access.log
[student@lab ~]$ cp *.log logs/
[student@lab ~]$ ls -l logs/
total 0
-rw-rw-r--. 1 student student 0 Jan 30 10:37 access.log
-rw-rw-r--. 1 student student 0 Jan 30 10:37 app.log
-rw-rw-r--. 1 student student 0 Jan 30 10:37 error.log
```

3.3 Рекурсивное копирование каталога с сохранением атрибутов
Создайте полную копию каталога `webapp` в `webapp_backup` с сохранением всех атрибутов и структуры.

```sh
cp -a webapp webapp_backup
ls -l
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ cp -a webapp webapp_backup
[student@lab ~]$ ls -l
total 0
drwxrwxr-x. 3 student student 20 Jan 30 10:30 webapp
drwxrwxr-x. 3 student student 20 Jan 30 10:30 webapp_backup
```

---

### 4. Работа с командой mv

4.1 Переименование файла конфигурации
Переименуйте файл `nginx.conf` в `nginx_main.conf` для лучшей идентификации.

```sh
mv nginx.conf nginx_main.conf
ls -l nginx*.conf
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mv nginx.conf nginx_main.conf
[student@lab ~]$ ls -l nginx*.conf
-rw-rw-r--. 1 student student 0 Jan 30 10:35 nginx.conf.bak
-rw-rw-r--. 1 student student 0 Jan 30 10:16 nginx_main.conf
```

4.2 Перемещение файлов в соответствующий каталог
Переместите все конфигурационные файлы `.conf` в каталог `webapp/config/`.

```sh
mv *.conf webapp/config/
ls -l webapp/config/
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mv *.conf webapp/config/
[student@lab ~]$ ls -l webapp/config/
total 0
drwxrwxr-x. 2 student student  6 Jan 30 10:30 nginx
-rw-rw-r--. 1 student student  0 Jan 30 10:35 nginx.conf.bak
-rw-rw-r--. 1 student student  0 Jan 30 10:16 nginx_main.conf
-rw-rw-r--. 1 student student  0 Jan 30 10:16 proxy.conf
-rw-rw-r--. 1 student student  0 Jan 30 10:16 ssl.conf
```

### 4.3 Переименование каталога проекта
Переименуйте каталог `webapp_backup` в `webapp_2026-01-30` для архивирования версии.

```sh
mv webapp_backup webapp_2026-01-30
ls -ld webapp*
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mv webapp_backup webapp_2026-01-30
[student@lab ~]$ ls -ld webapp*
drwxrwxr-x. 3 student student 20 Jan 30 10:30 webapp
drwxrwxr-x. 3 student student 20 Jan 30 10:30 webapp_2026-01-30
```

---

### 5. Работа с командой rm (удаление файлов)

5.1 Удаление временного файла
Удалите временный лог-файл `app.log` из текущего каталога.

```sh
ls -l app.log
rm app.log
ls -l app.log
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ls -l app.log
-rw-rw-r--. 1 student student 0 Jan 30 10:20 app.log
[student@lab ~]$ rm app.log
[student@lab ~]$ ls -l app.log
ls: cannot access 'app.log': No such file or directory
```

5.2 Удаление нескольких файлов с подтверждением
Удалите файлы `access.log` и `error.log` с запросом подтверждения для каждого файла.

```sh
rm -i access.log error.log
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ rm -i access.log error.log
rm: remove regular empty file 'access.log'? y
rm: remove regular empty file 'error.log'? y
[student@lab ~]$
```

5.3 Принудительное удаление файлов
Удалите все файлы `.bak` без запроса подтверждения с использованием ключа `-f`.

```sh
touch test1.bak test2.bak test3.bak
rm -f *.bak
ls -l *.bak
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ touch test1.bak test2.bak test3.bak
[student@lab ~]$ rm -f *.bak
[student@lab ~]$ ls -l *.bak
ls: cannot access '*.bak': No such file or directory
```

5.4 Используйте globbing-символ. Удалите только pdf-файлы, используя один globbing-символ:
```sh
rm *.pdf -v
```

---

### 6. Работа с командой rm (удаление пустых каталогов)

6.1 Удаление пустого каталога
Создайте пустой каталог `temp` и удалите его.

```sh
mkdir temp
ls -ld temp
rm -d temp
ls -ld temp
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir temp
[student@lab ~]$ ls -ld temp
drwxrwxr-x. 2 student student 6 Jan 30 10:50 temp
[student@lab ~]$ rm -d temp
[student@lab ~]$ ls -ld temp
ls: cannot access 'temp': No such file or directory
```

6.2 Попытка удалить непустой каталог простой командой
Попробуйте удалить непустой каталог `logs` без рекурсивного ключа и увидите сообщение об ошибке.

```sh
ls logs/
rm -d logs
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ls logs/
access.log  app.log  error.log
[student@lab ~]$ rm -d logs
rm: cannot remove 'logs': Directory not empty
```

---

### 7. Работа с командой rm (удаление непустых каталогов)

7.1 Рекурсивное удаление каталога с содержимым
Удалите каталог `webapp_2026-01-30` со всем его содержимым рекурсивно.

```sh
ls -R webapp_2026-01-30
rm -r webapp_2026-01-30
ls -ld webapp_2026-01-30
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ ls -R webapp_2026-01-30
webapp_2026-01-30:
config

webapp_2026-01-30/config:
nginx  nginx.conf.bak  nginx_main.conf  proxy.conf  ssl.conf
[student@lab ~]$ rm -r webapp_2026-01-30
[student@lab ~]$ ls -ld webapp_2026-01-30
ls: cannot access 'webapp_2026-01-30': No such file or directory
```

7.2 Принудительное рекурсивное удаление без подтверждения
Создайте тестовую структуру каталогов и удалите её полностью без запросов подтверждения.

```sh
mkdir -p test_dir/subdir1/subdir2
touch test_dir/file1.txt test_dir/subdir1/file2.txt
rm -rf test_dir
ls -ld test_dir
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir -p test_dir/subdir1/subdir2
[student@lab ~]$ touch test_dir/file1.txt test_dir/subdir1/file2.txt
[student@lab ~]$ rm -rf test_dir
[student@lab ~]$ ls -ld test_dir
ls: cannot access 'test_dir': No such file or directory
```

7.3 Безопасное удаление с выводом информации
Удалите каталог `environments` с выводом подробной информации о каждом удаляемом объекте.

```sh
rm -rfv environments
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ rm -rfv environments
removed directory 'environments/dev'
removed directory 'environments/staging'
removed directory 'environments/production'
removed directory 'environments'
```

---

### 8. Работа с командой tar (создание архивов)

8.1 Создание архива каталога с логами
Создайте сжатый tar-архив `logs_backup.tar.gz` из каталога `logs` для резервного копирования.

```sh
tar -czf logs_backup.tar.gz logs/
ls -lh logs_backup.tar.gz
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ tar -czf logs_backup.tar.gz logs/
[student@lab ~]$ ls -lh logs_backup.tar.gz
-rw-rw-r--. 1 student student 156 Jan 30 11:00 logs_backup.tar.gz
```

8.2 Создание архива с подробным выводом
Создайте архив каталога `webapp` с выводом списка архивируемых файлов на экран.

```sh
tar -czvf webapp_backup.tar.gz webapp/
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ tar -czvf webapp_backup.tar.gz webapp/
webapp/
webapp/config/
webapp/config/nginx/
webapp/config/nginx.conf.bak
webapp/config/nginx_main.conf
webapp/config/proxy.conf
webapp/config/ssl.conf
```

8.3 Создание несжатого архива
Создайте несжатый tar-архив `configs.tar` из всех файлов `.conf` для быстрого доступа.

```sh
tar -cf configs.tar webapp/config/*.conf
ls -lh configs.tar
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ tar -cf configs.tar webapp/config/*.conf
[student@lab ~]$ ls -lh configs.tar
-rw-rw-r--. 1 student student 10K Jan 30 11:05 configs.tar
```

---

### 9. Работа с командой tar (просмотр содержимого архивов)

9.1 Просмотр содержимого архива
Просмотрите список файлов в архиве `webapp_backup.tar.gz` без его распаковки.

```sh
tar -tzf webapp_backup.tar.gz
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ tar -tzf webapp_backup.tar.gz
webapp/
webapp/config/
webapp/config/nginx/
webapp/config/nginx.conf.bak
webapp/config/nginx_main.conf
webapp/config/proxy.conf
webapp/config/ssl.conf
```

9.2 Подробный просмотр с атрибутами файлов
Просмотрите подробную информацию о содержимом архива `logs_backup.tar.gz` с правами доступа и размерами.

```sh
tar -tzvf logs_backup.tar.gz
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ tar -tzvf logs_backup.tar.gz
drwxrwxr-x student/student   0 2026-01-30 10:37 logs/
-rw-rw-r-- student/student   0 2026-01-30 10:37 logs/access.log
-rw-rw-r-- student/student   0 2026-01-30 10:37 logs/app.log
-rw-rw-r-- student/student   0 2026-01-30 10:37 logs/error.log
```

---

### 10. Работа с командой tar (извлечение архивов)

10.1 Извлечение архива в текущий каталог
Извлеките содержимое архива `webapp_backup.tar.gz` в текущий каталог.

```sh
mkdir restore_test && cd restore_test
tar -xzf ../webapp_backup.tar.gz
ls -l
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ mkdir restore_test && cd restore_test
[student@lab restore_test]$ tar -xzf ../webapp_backup.tar.gz
[student@lab restore_test]$ ls -l
total 0
drwxrwxr-x. 3 student student 20 Jan 30 10:30 webapp
```

10.2 Извлечение архива с подробным выводом
Извлеките архив `logs_backup.tar.gz` с отображением процесса извлечения каждого файла.

```sh
tar -xzvf logs_backup.tar.gz
```

Ожидаемый вывод терминала:

```sh
[student@lab restore_test]$ tar -xzvf ../logs_backup.tar.gz
logs/
logs/access.log
logs/app.log
logs/error.log
```

10.3 Извлечение архива в конкретный каталог
Извлеките содержимое архива `configs.tar` в каталог `/tmp/configs_restore`.

```sh
mkdir -p /tmp/configs_restore
tar -xf configs.tar -C /tmp/configs_restore
ls -l /tmp/configs_restore/webapp/config/
```

Ожидаемый вывод терминала:

```sh
[student@lab restore_test]$ mkdir -p /tmp/configs_restore
[student@lab restore_test]$ tar -xf ../configs.tar -C /tmp/configs_restore
[student@lab restore_test]$ ls -l /tmp/configs_restore/webapp/config/
total 0
-rw-rw-r--. 1 student student 0 Jan 30 10:35 nginx.conf.bak
-rw-rw-r--. 1 student student 0 Jan 30 10:16 nginx_main.conf
-rw-rw-r--. 1 student student 0 Jan 30 10:16 proxy.conf
-rw-rw-r--. 1 student student 0 Jan 30 10:16 ssl.conf
```

---

### 11. Работа с командой dd (создание файлов фиксированного размера)

11.1 Создание тестового файла заданного размера
Создайте файл размером 100 МБ, заполненный нулями, для тестирования производительности диска.

```sh
dd if=/dev/zero of=testfile.dat bs=1M count=100
ls -lh testfile.dat
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ dd if=/dev/zero of=testfile.dat bs=1M count=100
100+0 records in
100+0 records out
104857600 bytes (105 MB, 100 MiB) copied, 0.123456 s, 849 MB/s
[student@lab ~]$ ls -lh testfile.dat
-rw-rw-r--. 1 student student 100M Jan 30 11:30 testfile.dat
```

11.2 Создание файла подкачки (swap-файла)
Создайте файл подкачки размером 1 ГБ для расширения виртуальной памяти системы.

```sh
dd if=/dev/zero of=swapfile bs=1G count=1
ls -lh swapfile
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ dd if=/dev/zero of=swapfile bs=1G count=1
1+0 records in
1+0 records out
1073741824 bytes (1.1 GB, 1.0 GiB) copied, 1.23456 s, 869 MB/s
[student@lab ~]$ ls -lh swapfile
-rw-rw-r--. 1 student student 1.0G Jan 30 11:35 swapfile
```

11.3 Создание разреженного файла для виртуального диска
Создайте разреженный файл размером 10 ГБ с использованием seek для экономии дискового пространства.

```sh
dd if=/dev/zero of=sparse.img bs=1 count=0 seek=10G
ls -lh sparse.img
du -h sparse.img
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ dd if=/dev/zero of=sparse.img bs=1 count=0 seek=10G
0+0 records in
0+0 records out
0 bytes copied, 0.000123 s, 0.0 kB/s
[student@lab ~]$ ls -lh sparse.img
-rw-rw-r--. 1 student student 10G Jan 30 11:40 sparse.img
[student@lab ~]$ du -h sparse.img
0       sparse.img
```

---

### 12. Работа с командой dd (резервное копирование и клонирование)

12.1 Создание резервной копии загрузочного раздела MBR
Создайте резервную копию первых 512 байт диска (MBR) для возможности восстановления загрузчика.

```sh
sudo dd if=/dev/sda of=mbr_backup.img bs=512 count=1
ls -lh mbr_backup.img
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sudo dd if=/dev/sda of=mbr_backup.img bs=512 count=1
1+0 records in
1+0 records out
512 bytes copied, 0.00123 s, 416 kB/s
[student@lab ~]$ ls -lh mbr_backup.img
-rw-r--r--. 1 root root 512 Jan 30 11:45 mbr_backup.img
```

12.2 Создание побайтной копии USB-накопителя
Создайте полный образ USB-накопителя для последующего клонирования или восстановления данных.

```sh
sudo dd if=/dev/sdb of=usb_backup.img bs=4M status=progress
ls -lh usb_backup.img
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ sudo dd if=/dev/sdb of=usb_backup.img bs=4M status=progress
2097152000 bytes (2.1 GB, 2.0 GiB) copied, 45 s, 46.6 MB/s
524288000 bytes (524 MB, 500 MiB) copied, 56.7890 s, 9.2 MB/s
[student@lab ~]$ ls -lh usb_backup.img
-rw-r--r--. 1 root root 7.5G Jan 30 11:50 usb_backup.img
```

---

### 13. Работа с командой dd (тестирование производительности)

13.1 Тестирование скорости записи на диск
Протестируйте скорость записи на диск, создав файл размером 1 ГБ с отображением прогресса.

```sh
dd if=/dev/zero of=write_test.tmp bs=1M count=1024 oflag=direct status=progress
rm write_test.tmp
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ dd if=/dev/zero of=write_test.tmp bs=1M count=1024 oflag=direct status=progress
536870912 bytes (537 MB, 512 MiB) copied, 5 s, 107 MB/s
1073741824 bytes (1.1 GB, 1.0 GiB) copied, 10.2345 s, 105 MB/s
1024+0 records in
1024+0 records out
1073741824 bytes (1.1 GB, 1.0 GiB) copied, 10.2345 s, 105 MB/s
[student@lab ~]$ rm write_test.tmp
```

13.2 Тестирование скорости чтения с диска
Протестируйте скорость чтения данных с диска, считав случайные данные размером 500 МБ.

```sh
dd if=/dev/urandom of=read_test.tmp bs=1M count=500
dd if=read_test.tmp of=/dev/null bs=1M status=progress
rm read_test.tmp
```

Ожидаемый вывод терминала:

```sh
[student@lab ~]$ dd if=/dev/urandom of=read_test.tmp bs=1M count=500
500+0 records in
500+0 records out
524288000 bytes (524 MB, 500 MiB) copied, 45.6789 s, 11.5 MB/s
[student@lab ~]$ dd if=read_test.tmp of=/dev/null bs=1M status=progress
314572800 bytes (315 MB, 300 MiB) copied, 2 s, 157 MB/s
524288000 bytes (524 MB, 500 MiB) copied, 3.12345 s, 168 MB/s
500+0 records in
500+0 records out
524288000 bytes (524 MB, 500 MiB) copied, 3.12345 s, 168 MB/s
[student@lab ~]$ rm read_test.tmp
```

---

### Контрольные вопросы

1. В чем разница между командами `cp` и `mv`? Когда следует использовать каждую из них?
2. Почему важно использовать ключ `-i` при удалении файлов командой `rm`?
3. Какие ключи команды `tar` используются для создания, просмотра и извлечения архивов?
4. Чем отличается удаление пустого каталога от удаления непустого? Какие ключи необходимо использовать?
5. Зачем использовать сжатие при создании tar-архивов и какой ключ за это отвечает?
6. В чем разница между `/dev/zero` и `/dev/urandom` при использовании команды `dd`?
7. Что такое разреженный файл и в каких случаях его целесообразно использовать?
8. Почему важно быть осторожным при использовании команды `dd` с блочными устройствами?

---

### Заключение

В данной практической работе вы освоили основные команды для управления файлами и каталогами в Linux:
- **touch** — создание пустых файлов и обновление временных меток
- **mkdir** — создание каталогов и структур директорий
- **cp** — копирование файлов и каталогов
- **mv** — перемещение и переименование объектов
- **rm** — удаление файлов, пустых и непустых каталогов
- **tar** — создание, просмотр и извлечение архивов
- **dd** — низкоуровневое копирование данных, создание файлов фиксированного размера, резервное копирование разделов и тестирование производительности

Эти команды являются фундаментальными инструментами Linux-администратора и используются для управления файловой системой, резервного копирования данных, тестирования оборудования и организации рабочего пространства сервера.

---

### Вопросы для самопроверки
1. Рассмотрим приведенный ниже список:
```sh
$ ls -lh
total 60K
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Desktop
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Documents
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Downloads
-rw-r--r-- 1 frank frank 21 Sep 7 12:59 emp_name
-rw-r--r-- 1 frank frank 20 Sep 7 13:03 emp_salary
-rw-r--r-- 1 frank frank 8.8K Apr 1 2018 examples.desktop
-rw-r--r-- 1 frank frank 10 Sep 1 2018 file1
-rw-r--r-- 1 frank frank 10 Sep 1 2018 file2
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Music
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Pictures
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Public
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Templates
drwxr-xr-x 2 frank frank 4.0K Apr 1 2018 Videos
```
- Что представляет собой символ `d` в выходных данных?
    <details>
    <summary>Вариант ответа</summary>

    `d` - это символ, идентифицирующий каталог.
    
    </details>
<br> 


- Почему размеры приводятся в человекочитаемом формате?
    <details>
    <summary>Вариант ответа</summary>

    Из-за опции `-h`.
    
    </details>
<br> 


- Что изменится в выводе, если использовать `ls` без аргумента?
    <details>
    <summary>Вариант ответа</summary>

    Будут представлены только имена каталогов и файлов.
    
    </details>
<br> 


2. Рассмотрим приведенную ниже команду:
    ```sh
    $ cp /home/frank/emp_name /home/frank/backup
    ```
- Что произойдет с файлом **emp_name** при успешном выполнении этой команды?
    <details>
    <summary>Вариант ответа</summary>

    **emp_name** будет скопирован в резервную копию.
    
    </details>
<br> 


- Если бы **emp_name** был каталогом, какой параметр следует добавить в команду `cp` для ее выполнения?
    <details>
    <summary>Вариант ответа</summary>

    параметр `-r`
    
    </details>
<br> 


- Если теперь команду cp заменить на команду mv, то каких результатов вы ожидаете?
    <details>
    <summary>Вариант ответа</summary>

    emp_name будет перемещен в резервную копию. Он больше не будет присутствовать в домашнем каталоге пользователя frank.
    
    </details>
<br> 


3. Рассмотрим листинг:
    ```sh
    $ ls
    file1.txt file2.txt file3.txt file4.txt
    ```
    Какой подстановочный знак поможет удалить все содержимое этого каталога?
    <details>
    <summary>Вариант ответа</summary>

    Звездочка `*`.
    
    </details>
<br> 


4. Исходя из предыдущего листинга, какие файлы будут отображены следующей командой?

    ```sh
    $ ls file*.txt
    ```
    <details>
    <summary>Вариант ответа</summary>

    Все, поскольку символ "звездочка" обозначает любое количество символов.
    
    </details>
<br> 


5. Дополните команду, добавив в квадратные скобки соответствующие цифры и символы, которые бы перечисляли все содержимое, приведенное выше:
    ```sh
    $ ls file[].txt
    ```
    <details>
    <summary>Вариант ответа</summary>

    Необходимо ввести `file[0-9].txt`
    
    </details>
<br>     


6. Каталог **/home/lpi/databases** содержит множество файлов, в том числе: **db-1.tar.gz**, **db-2.tar.gz** и **db-3.tar.gz**. Какую команду можно использовать, чтобы перечислить только упомянутые файлы?

    <details>
    <summary>Вариант ответа</summary>

    ```sh
    ls db-[1-3].tar.gz
    ```
    
    </details>
<br> 




7.   Рассмотрим следующее перечисление:
```sh
$ find /home/frank/Documents/ -type d
/home/frank/Documents/
/home/frank/Documents/animal
/home/frank/Documents/animal/domestic
/home/frank/Documents/animal/wild
```

- Какие файлы выведет эта команда?
    <details>
    <summary>Вариант ответа</summary>

    Каталоги.
    
    </details>
<br> 


- В каком каталоге начинается поиск?
    <details>
    <summary>Вариант ответа</summary>

    **/home/frank/Documents**
    
    </details>
<br> 


8. Пользователь хочет сжать свою папку резервного копирования. Для этого он использует следующую команду:
    ```sh
    $ tar cvf /home/frank/backup.tar.gz /home/frank/dir1
    ```
    Какой опции не хватает для сжатия резервной копии с помощью алгоритма gzip?
    <details>
    <summary>Вариант ответа</summary>

    Опция `-z`.
    
    </details>
<br>