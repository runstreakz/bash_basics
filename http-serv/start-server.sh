#!/bin/bash

echo "Запуск HTTP-сервера на порту 8080..."

echo "Файлы доступны по адресу: http://172/17.251.9:8080"

cd ~/projects/bash_basics/http-serv

nohup python3 -m http.server 8080 > server.log 2>&1 &

