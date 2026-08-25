#!/bin/bash

# Проверяем, существует ли файл access.log
if [ ! -f "access.log" ]; then
    echo "Ошибка: Файл access.log не найден!"
    exit 1
fi

# Создаем отчет
{
    echo "Отчет о логе веб-сервера"
    echo "=============="
    
    # 1. Общее количество запросов
    total_requests=$(wc -l < access.log)
    echo "Общее количество запросов:    $total_requests"
    
    # 2. Количество уникальных IP-адресов (строго с awk)
    unique_ips=$(awk '{print $1}' access.log | sort -u | wc -l)
    echo "Количество уникальных IP-адресов:    $unique_ips"
    echo ""
    
    # 3. Количество запросов по методам (строго с awk)
    echo "Количество запросов по методам:"
    awk '{print $6}' access.log | sed 's/"//g' | sort | uniq -c | awk '{print "   " $2 " " $1}'
    echo ""
    
    # 4. Самый популярный URL (строго с awk)
    echo -n "Самый популярный URL:    "
    awk '{print $7}' access.log | sort | uniq -c | sort -rn | head -1 | awk '{print $2 "    " $1}'
    
} > report.txt

echo "Отчет сохранен в файл report.txt"
