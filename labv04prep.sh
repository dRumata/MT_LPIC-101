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
