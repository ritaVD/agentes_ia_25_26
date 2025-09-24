#!/bin/bash
# @author: Rita Vicente
# @ comment: 
# @description: Es un Script que lanza los comandos CURL para probar GET, POST, PUT, PATCH Y DELETE

echo "=== Test de GET ==="
curl -X GET https://jsonplaceholder.typicode.com/posts/1
echo -e "\n"

echo "=== Test de POST ==="
curl -X POST https://jsonplaceholder.typicode.com/posts \
  -H "Content-Type: application/json" \
  -d '{"title": "Nuevo Post", "body": "Contenido del post", "userId": 1}'
echo -e "\n"

echo "=== Test de PUT ==="
curl -X PUT https://jsonplaceholder.typicode.com/posts/1 \
  -H "Content-Type: application/json" \
  -d '{"id": 1, "title": "Post actualizado", "body": "Este es el cuerpo actualizado", "userId": 1}'
echo -e "\n"

echo "=== Test de PATCH ==="
curl -X PATCH https://jsonplaceholder.typicode.com/posts/1 \
  -H "Content-Type: application/json" \
  -d '{"title": "Título actualizado parcialmente"}'
echo -e "\n"

echo "=== Test de DELETE ==="
curl -X DELETE https://jsonplaceholder.typicode.com/posts/1
echo -e "\n"

echo "Test realizados"