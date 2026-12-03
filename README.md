# Tienda Digital de Videojuegos

Este proyecto es una API para una tienda de videojuegos en línea. Con ella se pueden registrar desarrolladoras, videojuegos, usuarios y las licencias que compra cada usuario.

Todo el proyecto corre con Docker en 3 contenedores: uno para la base de datos, uno para la API y uno para la página web.

Tecnologías que usé: Node.js, Express, PostgreSQL, Swagger, nginx y Docker Compose.

## Cómo ejecutarlo

Necesitas tener instalado Docker. Después, en la carpeta del proyecto:

```bash
cp .env.example .env
docker compose up -d --build
```

Cuando termine, puedes entrar a:

- Página de la tienda: http://localhost:8081
- Documentación de la API (Swagger): http://localhost:3000/api-docs
- Lista de videojuegos: http://localhost:3000/api/videojuegos

Para apagarlo:

```bash
docker compose down
```

## Contenedores

| Contenedor | Qué hace | Puerto |
|---|---|---|
| tienda_db | Base de datos PostgreSQL | 5433 |
| tienda_api | La API con Node.js y Express | 3000 |
| tienda_web | La página web de la tienda | 8081 |

## Carpetas del proyecto

```
tienda-videojuegos-docker/
├── docker-compose.yml   configuración de los 3 contenedores
├── .env.example         ejemplo de las variables (usuario, contraseña, puertos)
├── db/init.sql          crea las tablas y los datos de prueba
├── backend/             código de la API
├── frontend/            página web
└── docs/                documentación
```

## Documentación

- [Cómo instalar y ejecutar el proyecto](docs/DEPLOYMENT.md)
- [Cómo está diseñado el proyecto](docs/DESIGN.md)
- [Guía de uso](docs/USER_GUIDE.md)
