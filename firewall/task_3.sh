#!/bin/bash

# Сброс предыдущих правил
ufw --force reset

# Политики по умолчанию
ufw default deny incoming

ufw default allow outgoing


# Доступ к веб-серверу
ufw allow 80/tcp

ufw allow 443/tcp


# БД только для внутренней сети
ufw allow from 192.168.1.0/24 to any port 3306 proto tcp

# SSH — только для администраторов
ufw allow from 10.0.0.0/24 to any port 22 proto tcp


ufw enable
ufw logging on
