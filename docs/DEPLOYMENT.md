# Cómo instalar y ejecutar el proyecto

## Lo que necesitas

- Docker con Docker Compose. Puedes revisar si lo tienes con:

```bash
docker --version
docker compose version
```

- Conexión a internet la primera vez, para descargar las imágenes de Docker.
- Que los puertos 3000, 8081 y 5433 no los esté usando otro programa.

Si usas Arch Linux, Docker se instala así:

```bash
sudo pacman -S docker docker-compose
sudo systemctl enable --now docker
sudo usermod -aG docker $USER
```

Después de esto hay que cerrar sesión y volver a entrar.

## Paso 1: Configurar las variables

El proyecto trae un archivo `.env.example` con el usuario, la contraseña de la base de datos y los puertos. Hay que copiarlo con el nombre `.env`:

```bash
cp .env.example .env
```

Estas son las variables:

| Variable | Valor | Para qué es |
|---|---|---|
| POSTGRES_USER | admin | Usuario de la base de datos |
| POSTGRES_PASSWORD | password123 | Contraseña de la base de datos |
| POSTGRES_DB | tienda_videojuegos | Nombre de la base de datos |
| API_PORT | 3000 | Puerto de la API |
| WEB_PORT | 8081 | Puerto de la página web |
| DB_HOST_PORT | 5433 | Puerto para entrar a la base de datos con pgAdmin |

El archivo `.env` no se sube a GitHub para no compartir la contraseña.

## Paso 2: Levantar los contenedores

```bash
docker compose up -d --build
```

La primera vez tarda un poco porque descarga todo. Lo que pasa es:

1. Se crea el contenedor de la base de datos y se ejecuta `db/init.sql`, que crea las 4 tablas con sus datos de prueba: 11 desarrolladoras, 18 videojuegos, 12 usuarios y 25 licencias.
2. Cuando la base de datos está lista, arranca la API.
3. Cuando la API está lista, arranca la página web.

## Paso 3: Revisar que funcione

```bash
docker compose ps
```

Los 3 contenedores deben aparecer como "running".

También puedes abrir en el navegador:

- http://localhost:3000/health debe decir `"status":"ok"`
- http://localhost:3000/api/videojuegos debe mostrar los 18 videojuegos
- http://localhost:8081 debe mostrar la tienda

## Los datos se guardan

La información de la base de datos se guarda en un volumen de Docker llamado `postgres_data`. Así, aunque apagues los contenedores, los datos no se pierden.

Si quieres regresar la base de datos a como estaba al inicio (con los datos de prueba), usa:

```bash
docker compose down -v
docker compose up -d --build
```

Esto borra todos los datos que agregaste.

## Comandos útiles

| Para | Comando |
|---|---|
| Ver si los contenedores están corriendo | `docker compose ps` |
| Ver los mensajes de la API | `docker compose logs backend` |
| Apagar | `docker compose down` |
| Volver a encender | `docker compose up -d` |
| Aplicar cambios en el código | `docker compose up -d --build` |
| Reiniciar la base de datos | `docker compose down -v` y luego `docker compose up -d --build` |

Para conectarte con pgAdmin usa: host `localhost`, puerto `5433`, base de datos `tienda_videojuegos`, y el usuario y la contraseña del archivo `.env`.

## Problemas comunes

**Dice que falta una variable (`required variable ... is missing a value`)**
No creaste el archivo `.env`. Ejecuta `cp .env.example .env`.

**Dice que el puerto ya está en uso (`port is already allocated`)**
Otro programa o contenedor está usando ese puerto. Revisa con `docker ps` y detenlo con `docker stop nombre_del_contenedor`. También puedes cambiar el puerto en el archivo `.env`.

**La API no arranca o sale `password authentication failed`**
Puede ser que cambiaste la contraseña en `.env` después de crear la base de datos. Ejecuta `docker compose down -v` y vuelve a levantar todo.

**Cambié `init.sql` y no se aplican los cambios**
Ese archivo solo se ejecuta la primera vez. Usa `docker compose down -v` y vuelve a levantar.

**Sale `permission denied` al usar docker**
Tu usuario no tiene permiso. Ejecuta `sudo usermod -aG docker $USER` y vuelve a iniciar sesión.

**La letra de la página se ve diferente**
La fuente Inter se descarga de internet. Sin conexión se usa la fuente del sistema, pero todo funciona igual.
