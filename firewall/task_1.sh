#!/bin/bash

# Запретить все входящие соединения
ufw default deny incoming

# Разрешить все исходящие соединения
ufw default allow outgoing


ufw allow ssh comment "22/tcp"

ufw allow http comment "80/tcp"

ufw allow https comment "443/tcp"

ufw --force enable

ufw status verbose

