## Практическая работа 2. 
## Работа с командной строкой.

> Соответствие LPI101: (103.1 Work on the command line)

---
### Цель работы
Изучить базовые команды Linux для навигации в системе, получения справочной информации и работы с переменными окружения.

---

### 1. Работа с командой pwd

1.1 Определение текущего рабочего каталога

Выведите на экран полный путь к текущему рабочему каталогу с помощью команды pwd.

```sh
pwd
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ pwd
/home/student
```

1.2 Проверка работы pwd после смены каталога

Перейдите в каталог `/etc` и снова выполните команду pwd, чтобы убедиться в смене рабочего каталога.

```sh
cd /etc
pwd
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ cd /etc
[student@lab etc]$ pwd
/etc
```

---

### 2. Работа с командой uname

2.1 Получение информации о версии ядра

Вам необходимо уточнить релиз ядра операционной системы. Используйте команду uname и дополнительный ключ -r.

```sh
uname -r
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ uname -r
5.14.0-611.13.1.el9_7.x86_64
```

2.2 Получение полной информации о системе

Получите полную информацию о системе с помощью команды uname и ключа -a.

```sh
uname -a
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ uname -a
Linux lab.local 5.14.0-611.13.1.el9_7.x86_64 #1 SMP PREEMPT_DYNAMIC Thu Dec 11 04:57:59 EST 2025 x86_64 x86_64 x86_64 GNU/Linux
```

2.3 Определение архитектуры процессора

Узнайте архитектуру процессора вашей системы с помощью ключа -m.

```sh
uname -m
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ uname -m
x86_64
```

---

### 3. Работа с командой man

3.1 Просмотр справки по команде ls

Откройте руководство по команде ls с помощью команды man.

```sh
man ls
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ man ls
LS(1)                     User Commands                    LS(1)

NAME
       ls - list directory contents

SYNOPSIS
       ls [OPTION]... [FILE]...
...
(нажмите q для выхода из справки)
```

3.2 Поиск информации в конкретной секции руководства

Откройте справку по команде passwd из секции 1 (пользовательские команды).

```sh
man 1 passwd
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ man 1 passwd
PASSWD(1)                 User Commands                 PASSWD(1)

NAME
       passwd - update user's authentication tokens
...
```

---

### 4. Работа с командой apropos

4.1 Поиск команд для работы с сетью

Найдите все команды, связанные с сетевыми интерфейсами, используя ключевое слово "network".

```sh
apropos network
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ apropos network
ip (8)               - show / manipulate routing, network devices...
ifconfig (8)         - configure a network interface
netstat (8)          - Print network connections, routing tables...
...
```

4.2 Поиск команд для управления пользователями

Найдите команды, относящиеся к управлению пользователями, используя слово "user".

```sh
apropos user
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ apropos user
useradd (8)          - create a new user or update default new user...
userdel (8)          - delete a user account and related files
usermod (8)          - modify a user account
...
```

---

### 5. Работа с командой type

5.1 Определение типа команды cd

Узнайте, является ли команда cd внешней программой или встроенной командой оболочки.

```sh
type cd
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ type cd
cd is a shell builtin
```

5.2 Определение местоположения команды ls

Определите расположение исполняемого файла команды ls.

```sh
type ls
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ type ls
ls is aliased to `ls --color=auto'
```

5.3 Получение подробной информации о команде

Используйте ключ -a для получения всех возможных вариантов команды echo.

```sh
type -a echo
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ type -a echo
echo is a shell builtin
echo is /usr/bin/echo
```

---

### 6. Работа с командой which

6.1 Поиск исполняемого файла команды grep

Найдите полный путь к исполняемому файлу команды grep.

```sh
which grep
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ which grep
/usr/bin/grep
```

6.2 Поиск нескольких команд одновременно

Найдите расположение команд python3 и pip3.

```sh
which python3 pip3
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ which python3 pip3
/usr/bin/python3
/usr/bin/pip3
```

---

### 7. Работа с командой help

7.1 Получение справки по встроенной команде cd

Получите справку по встроенной команде оболочки cd.

```sh
help cd
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ help cd
cd: cd [-L|[-P [-e]] [-@]] [dir]
    Change the shell working directory.
    
    Change the current directory to DIR.  The default DIR is the value of the
    HOME shell variable.
...
```

7.2 Получение списка всех встроенных команд

Выведите список всех встроенных команд оболочки bash.

```sh
help
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ help
GNU bash, version 5.1.8(1)-release (x86_64-redhat-linux-gnu)
These shell commands are defined internally.  Type `help' to see this list.
Type `help name' to find out more about the function `name'.
...
 cd [-L|[-P [-e]] [-@]] [dir]
 echo [-neE] [arg ...]
 exit [n]
...
```

---

### 8. Работа с командой env

8.1 Просмотр всех переменных окружения

Выведите список всех переменных окружения текущей сессии.

```sh
env
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ env
SHELL=/bin/bash
USER=student
PATH=/usr/local/bin:/usr/bin:/usr/local/sbin:/usr/sbin
HOME=/home/student
LOGNAME=student
...
```

### 8.2 Поиск конкретной переменной окружения
Выведите только переменную PATH, используя фильтрацию через grep.

```sh
env | grep PATH
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ env | grep PATH
PATH=/usr/local/bin:/usr/bin:/usr/local/sbin:/usr/sbin
```

---

### 9. Работа с командой echo

9.1 Вывод текстовой строки

Выведите на экран приветственное сообщение с помощью команды echo.

```sh
echo "Hello, Linux Administrator!"
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ echo "Hello, Linux Administrator!"
Hello, Linux Administrator!
```

9.2 Вывод значения переменной окружения
Выведите значение переменной HOME, которая содержит путь к домашнему каталогу пользователя.

```sh
echo $HOME
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ echo $HOME
/home/student
```

9.3 Вывод нескольких переменных
Выведите значения переменных USER и SHELL в одной строке.

```sh
echo "User: $USER, Shell: $SHELL"
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ echo "User: $USER, Shell: $SHELL"
User: student, Shell: /bin/bash
```

---

### 10. Работа с командой export

10.1 Создание и экспорт переменной окружения
Создайте переменную MY_VAR со значением "TestValue" и экспортируйте её в окружение.

```sh
export MY_VAR="TestValue"
echo $MY_VAR
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ export MY_VAR="TestValue"
[student@lab ~]$ echo $MY_VAR
TestValue
```

10.2 Просмотр всех экспортированных переменных
Выведите список всех экспортированных переменных с помощью команды export без параметров.

```sh
export | grep MY_VAR
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ export | grep MY_VAR
declare -x MY_VAR="TestValue"
```

---

### 11: Работа с командой set

### 10.1 Просмотр всех переменных оболочки
Выведите список всех переменных оболочки (как локальных, так и экспортированных).

```sh
set | head -20
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ set | head -20
BASH=/bin/bash
BASHOPTS=checkwinsize:cmdhist:complete_fullquote:expand_aliases
BASH_ALIASES=()
BASH_ARGC=([0]="0")
BASH_ARGV=()
BASH_CMDS=()
...
```

### 11.2 Включение режима отладки
Включите режим отладки оболочки с помощью set -x, затем выполните простую команду и отключите режим.

```sh
set -x
echo "Debugging mode is on"
set +x
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ set -x
[student@lab ~]$ echo "Debugging mode is on"
+ echo 'Debugging mode is on'
Debugging mode is on
[student@lab ~]$ set +x
+ set +x
```

---

### 12. Работа с командой unset

12.1 Удаление переменной окружения

Создайте переменную TEST_VAR, выведите её значение, затем удалите её с помощью unset и попробуйте вывести снова.

```sh
export TEST_VAR="Temporary"
echo $TEST_VAR
unset TEST_VAR
echo $TEST_VAR
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ export TEST_VAR="Temporary"
[student@lab ~]$ echo $TEST_VAR
Temporary
[student@lab ~]$ unset TEST_VAR
[student@lab ~]$ echo $TEST_VAR

[student@lab ~]$
```

12.2 Проверка удаления переменной
Убедитесь, что переменная MY_VAR удалена из окружения, используя команду env.

```sh
export MY_VAR="ToDelete"
env | grep MY_VAR
unset MY_VAR
env | grep MY_VAR
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ export MY_VAR="ToDelete"
[student@lab ~]$ env | grep MY_VAR
MY_VAR=ToDelete
[student@lab ~]$ unset MY_VAR
[student@lab ~]$ env | grep MY_VAR
[student@lab ~]$
```

---

### 13. Работа с командой `history`

13.1 Просмотр истории команд
Выведите последние 10 команд из истории оболочки.

```sh
history 10
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ history 10
  501  pwd
  502  cd /etc
  503  uname -r
  504  man ls
  505  apropos network
  506  type cd
  507  which grep
  508  help cd
  509  env
  510  history 10
```

13.2 Выполнение команды из истории по номеру
Выполните команду номер `503 `из истории (замените номер на актуальный из вашей истории).

```sh
!503
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ !503
uname -r
5.14.0-611.13.1.el9_7.x86_64
```

13.3 Повторное выполнение последней команды
Повторно выполните последнюю выполненную команду с помощью `!!`.

```sh
echo "First execution"
!!
```

Ожидаемый вывод терминала:
```sh
[student@lab ~]$ echo "First execution"
First execution
[student@lab ~]$ !!
echo "First execution"
First execution
```

---
### 14. Работа с переменной `PATH`

14.1 Создайте простой скрипт в каталоге **myfiles/**, сделайте его исполняемым и попробуйте запустить его из другого каталога. 

```sh
mkdir ~/myfiles
touch myfiles/myscript.sh
echo '#!/bin/bash' >> myfiles/myscript.sh
echo 'echo Hello' >> myfiles/myscript.sh
chmod +x myfiles/myscript.sh
myscript.sh 
```

Ошибка: команда не найдена, так как каталог **myfiles** не входит в переменную окружения PATH
Для запуска скрипта необходимо указать путь к файлу скрипта: 
```sh
myfiles/myscript.sh
```

Ожидаемый вывод терминала:

```sh
Hello
```

14.2  Временно добавьте новый каталог (с именем **myfiles**, который находится в вашем домашнем каталоге) в переменную PATH с помощью команд `mkdir`
```sh
export PATH="/home/yourname/myfiles:$PATH"
myscript.sh
```

Ожидаемый вывод терминала:

```sh
Hello
```


14.3 Используйте команду `unset` для удаления переменной PATH. 

```sh
unset PATH 
```
это приведет к стиранию текущих настроек пути. 

14.4 Попробуйте выполнить команду  используя sudo. 
```sh
sudo cat /etc/shadow
```
 
Попытка вызвать двоичный файл без его абсолютного адреса будет неудачной. По этой причине попытка выполнить команду с помощью `sudo` (которая сама является двоичной программой, расположенной в каталоге **/usr/bin/sudo**) будет неудачной, если не указать ее абсолютное местоположение. Попробуйте следующую команду:

```sh
/usr/bin/sudo /bin/cat /etc/shadow
```

14.5 Сбросить **PATH** можно с помощью export или просто выйдя из оболочки.
Выйдите из оболочки.

---
### 15. Использование символов экранирования

15.1 Попробуйте выполнить команды, используя строки, состоящие из специальных символов, и применяя различные методы их экранирования. Обратите внимание на различия в поведении этих методов? 

Экранирование с помощью символов `"` сохранит специальные значения знака доллара, обратного знака и обратной косой черты. Экранирование с помощью символа `'`, напротив, приведет к тому, что все символы будут считаться буквальными.
Выполните:
```sh
mynewvar=goodbye
echo "$mynewvar"
```
Ожидаемый вывод терминала:
```sh
goodbye
```
Теперь попробуйти друго символ для экранирования:
```sh
echo '$mynewvar'
```
Ожидаемый вывод терминала:
```sh
$mynewvar
```

---

## Заключение

В данной практической работе вы изучили основные команды Linux для:
- Навигации в файловой системе (pwd)
- Получения информации о системе (uname)
- Работы со справочной системой (man, apropos, help)
- Определения типов команд (type, which)
- Управления переменными окружения (env, echo, export, set, unset)
- Работы с историей команд (history)

Эти команды составляют фундамент работы любого Linux-администратора и будут использоваться вами ежедневно.





---

### Вопросы для самопроверки

1. С помощью системы `man` можно определить, как указать команде `apropos` на вывод краткой команды, чтобы она выводила только краткое сообщение об использовании, а затем выходила из программы. 
    <details>
    <summary>Вариант ответа</summary>

    Запустите 
    ```
    man apropos
    ``` 
    и прокрутите вниз раздел "**Options**", пока не доберетесь до параграфа **--usage**.
    
    </details>
<br> 


2. С помощью системы `man` можно определить, какая лицензия на авторские права закреплена за командой `grep`. 
    <details>
    <summary>Вариант ответа</summary>

    Запустите 
    ```
    man grep
    ``` 
    и прокрутите страницу вниз до раздела "**Copyright**". Обратите внимание, что программа использует авторское право Free Software Foundation.

    </details>
<br> 

