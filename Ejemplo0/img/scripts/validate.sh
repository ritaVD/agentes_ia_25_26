#!/bin/bash
# @autor: Rita Vicente
# @comment: ~
# @description: Script que valida si tenemos instalados: git, node, npm, curl
# Crear un script utilizando el command -s verifique si tengo instalado o no los paquetes git, node, npm, curl. 
# Si alguno de dichos paquetes no esta en el sistemas mostraremos mensaje de erros

#clear
echo "Verificando los requisitos previos"

if command -v node > /dev/null 2>&1; then
	NODE_VERSION=$(node --version)
	echo "Node instalado correctamente; version: $NODE_VERSION"
else
	echo "NodeJS no esta instalado"
	exit 1
fi



if command -v git > /dev/null 2>&1; then
        GIT_VERSION=$(git --version)
        echo "Git instalado correctamente; version: $GIT_VERSION"
else
        echo "Git no esta instalado"
        exit 1
fi



if command -v npm > /dev/null 2>&1; then
        NPM_VERSION=$(npm --version)
        echo "NPM instalado correctamente; version: $NPM_VERSION"
else
        echo "npm no esta instalado"
        exit 1
fi

if command -v curl > /dev/null 2>&1; then
        CURL_VERSION=$(curl --version)
        echo "CURL instalado correctamente"
else
        echo "curl no esta instalado"
        exit 1
fi

echo "Todos los paquetes instalados correctamente"

