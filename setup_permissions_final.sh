#!/bin/bash
# Финальный скрипт настройки прав доступа
# Выполнять с правами root (sudo)

echo "=== НАСТРОЙКА ПРАВ ДОСТУПА ==="

# Создание директорий
mkdir -p /var/data/{Buhgalter,HR,PR,Supply_department}

# Создание пользователей
for user in Buh Hr Pr Sup HD_1; do
    id $user &>/dev/null || useradd -m -s /bin/bash $user
done

# Создание групп
for group in buh_group hr_group pr_group sup_group buh_sup hr_pr pr_buh sup_buh_read hd1_full hd1_hr_read buh_readers; do
    getent group $group &>/dev/null || groupadd $group
done

# Добавление пользователей в группы
usermod -aG buh_group Buh
usermod -aG hr_group Hr
usermod -aG pr_group Pr
usermod -aG sup_group Sup
usermod -aG buh_sup Buh
usermod -aG hr_pr Hr
usermod -aG pr_buh Pr
usermod -aG sup_buh_read Sup
usermod -aG hd1_full HD_1
usermod -aG hd1_hr_read HD_1
usermod -aG hd1_full Hr
usermod -aG hd1_full Pr
usermod -aG hd1_full Sup
usermod -aG hd1_full Buh  # Для доступа к Supply_department
usermod -aG buh_readers Pr
usermod -aG buh_readers Sup

# Установка владельцев
chown Buh:buh_group /var/data/Buhgalter
chown Hr:hr_group /var/data/HR
chown Pr:pr_group /var/data/PR
chown Sup:sup_group /var/data/Supply_department

# Создание тестовых файлов
touch /var/data/Buhgalter/buh_file1.txt /var/data/Buhgalter/buh_file2.txt
touch /var/data/HR/hr_file1.txt /var/data/HR/hr_file2.txt
touch /var/data/PR/pr_file1.txt /var/data/PR/pr_file2.txt
touch /var/data/Supply_department/sup_file1.txt /var/data/Supply_department/sup_file2.txt

# Настройка прав
chmod 750 /var/data/Buhgalter
chmod 750 /var/data/HR
chmod 750 /var/data/PR
chmod 750 /var/data/Supply_department

# Установка групп для доступа
chgrp hd1_full /var/data/Buhgalter
chgrp hd1_hr_read /var/data/HR
chgrp hd1_full /var/data/PR
chgrp hd1_full /var/data/Supply_department

# Добавление прав группам
chmod g+rwx /var/data/Buhgalter
chmod g+rx /var/data/HR
chmod g+rwx /var/data/PR
chmod g+rwx /var/data/Supply_department

# Закрытие доступа для других
chmod o-rwx /var/data/*

# Рекурсивное применение прав
chmod -R g+rwx /var/data/Buhgalter
chmod -R g+rx /var/data/HR
chmod -R g+rwx /var/data/PR
chmod -R g+rwx /var/data/Supply_department

echo "=== НАСТРОЙКА ЗАВЕРШЕНА ==="
ls -la /var/data/
