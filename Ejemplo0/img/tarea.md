# Tarea CURL

- Crear un documento que ejemplifique todas las posibles opciones del comando CURL
- Usar alguna web fake rest api para probar las posibles funcionalidades del comando CURL
- Crear /scrpits/test.sh que lance todos los posibles tests del comando curl para realizar 
  GET, POST, DELETE, PATCH, PUT


# ***COMANDO cURL*** #

## Métodos

### GET
Se utiliza para obtener datos del servidor

``` curl -X GET url ```

![captura4](img/captura4.png)

### POST
Enviar datos al servidor, como cuando se quiere crear un recurso

```  curl -X POST [URL] -d '[datos]' -H "Content-Type: application/json" ``` 

![captura5](img/captura5.png)

### PUT
Reemplza recursos existentes con nuevos datos
``` curl -X PUT [URL] -d '[datos]' -H "Content-Type: application/json" ```
![captura6](img/captura6.png)

### PATCH
Se utiliza para hacer actualizaciones parciales en los datos de un recurso
``` curl -X PATCH [URL] -d '[datos]' -H "Content-Type: application/json" ```
![captura7](img/captura7.png)


### DELETE
Se utiliza para eliminar un recurso del servidor

``` curl -X DELETE [URL] ```

![captura8](img/captura8.png)


Devuelve el contenido de la URL indicada (igual que el GET)

``` curl url```

![captura1](img/captura1.png)

-x se usa para forzar otros métodos

``` curl -x  GET url ``` 

Enviar datos:

Manda información en el cuerpo de la petición

``` curl -d  url ```
 
Añadir cabeceras

``` curl -H url ```

Muestra solo cabeceras de respuesta

```curl -I url ```  

Guardar respuestas en archivos -o (nombre) que guarda con el nombre
que eligas y -O que guarda con el mismo nombre que tengas en el servidor.

``` curl -o url ``
``` curl -O url ```

Sigue las redirecciones de una url a otra

``` curl -L url ```

Ver detalles de la conexión, muestra toda la comunicación

``` curl -v url ```

Silencia la salida, no muestra la barra de progreso ni errores en consola

``` curl -s url ```

Envia credenciales con autenticación Basic

```curl -u url ```

Subir archivos: envia archivos como si fuera un formulario

``` curl -X POST -F "archivo.png" url ``` 

Cookies: puedes mantener sesiones como si fuera un navegador 

Guarda cookies: 
``` curl -c archivo.txt url ```

Usa cookies ya guardadas:
``` curl -b archivo.txt url ```

## Tiempo máximo
Corta la petición si tardas más de 5 segundos


```curl --max-time 5 https://example.com/lento``` 

![captura2](img/captura2.png)

## Limitar la velocidad
Limita la velocidad de descarga

``` curl --limit-rate 200K -O https://example.com/grande.zip ```
![captura3](img/captura3.png)

