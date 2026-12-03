# Cómo está diseñado el proyecto

## Descripción

El proyecto es una tienda de videojuegos en línea. Guarda cuatro tipos de información:

- **Desarrolladoras:** las empresas que hacen los juegos, como Nintendo o Capcom.
- **Videojuegos:** el catálogo de la tienda, con su género y precio.
- **Usuarios:** los clientes registrados.
- **Licencias:** las compras. Cada licencia dice qué usuario compró qué juego, cuándo, y tiene un código de activación.

## Contenedores

El proyecto se divide en 3 contenedores que se comunican entre sí dentro de una red de Docker.

```mermaid
flowchart TB
    usuario(["Usuario"])

    subgraph docker["Docker"]
        web["tienda_web<br/>Página web (nginx)"]
        api["tienda_api<br/>API (Node.js + Express)"]
        db[("tienda_db<br/>Base de datos (PostgreSQL)")]
    end

    vol[["Volumen postgres_data"]]

    usuario -- "puerto 8081" --> web
    usuario -- "puerto 3000" --> api
    web -- "pide los datos" --> api
    api -- "consultas SQL" --> db
    db --- vol
```

- **tienda_web:** muestra la página de la tienda. Cuando la página necesita datos, nginx manda la petición a la API.
- **tienda_api:** recibe las peticiones, revisa que los datos estén bien y consulta la base de datos. También tiene la documentación en Swagger.
- **tienda_db:** guarda toda la información. Los datos se quedan en un volumen para que no se pierdan al apagar los contenedores.

Los contenedores arrancan en orden: primero la base de datos, luego la API y al final la página web. Cada uno espera a que el anterior esté listo.

## Cómo viaja una petición

Ejemplo: un usuario compra un juego desde la página.

```mermaid
sequenceDiagram
    participant U as Usuario
    participant W as Página web
    participant A as API
    participant D as Base de datos

    U->>W: Elige usuario y juego, y presiona Agregar
    W->>A: POST /api/licencias
    A->>A: Revisa los datos y genera el código
    A->>D: Guarda la licencia
    D-->>A: Licencia guardada
    A-->>W: Responde 201 con la licencia
    W-->>U: Muestra el aviso y actualiza la tabla
```

Si algo sale mal, por ejemplo el usuario no existe, la API responde con un error y la página lo muestra en un aviso rojo.

## Base de datos

```mermaid
erDiagram
    DESARROLLADORAS ||--o{ VIDEOJUEGOS : "publica"
    USUARIOS        ||--o{ LICENCIAS   : "compra"
    VIDEOJUEGOS     ||--o{ LICENCIAS   : "se vende"

    DESARROLLADORAS {
        int id PK
        string nombre_empresa
        string pais
    }
    VIDEOJUEGOS {
        int id PK
        string titulo
        string genero
        decimal precio
        int desarrolladora_id FK
    }
    USUARIOS {
        int id PK
        string nickname
        string correo
        date fecha_registro
    }
    LICENCIAS {
        int id PK
        date fecha_compra
        string codigo_activacion
        int usuario_id FK
        int videojuego_id FK
    }
```

Cómo se relacionan las tablas:

- Una desarrolladora puede tener muchos videojuegos.
- Un usuario puede comprar muchos juegos, y un juego lo pueden comprar muchos usuarios. Para eso está la tabla **licencias**, que une a los dos.

Reglas que puse en la base de datos:

- El precio tiene que ser mayor a 0.
- No se pueden repetir el nickname, el correo, el nombre de la empresa ni el código de activación.
- No se puede borrar una desarrolladora que tenga juegos, ni un juego o usuario que tenga licencias.

## Endpoints de la API

Cada tabla tiene las mismas 5 operaciones:

| Operación | Qué hace |
|---|---|
| GET /api/videojuegos | Muestra todos |
| GET /api/videojuegos/5 | Muestra uno por su id |
| POST /api/videojuegos | Crea uno nuevo |
| PUT /api/videojuegos/5 | Modifica uno |
| DELETE /api/videojuegos/5 | Elimina uno |

Lo mismo funciona con `/api/desarrolladoras`, `/api/usuarios` y `/api/licencias`. En total son 20 endpoints.

## Tecnologías

| Tecnología | Para qué la usé |
|---|---|
| PostgreSQL | Base de datos |
| Node.js y Express | Hacer la API |
| Swagger | Documentar y probar la API desde el navegador |
| nginx | Mostrar la página web |
| Docker Compose | Levantar los 3 contenedores con un solo comando |

## Por qué lo hice así

- **Docker:** cualquier persona puede ejecutar el proyecto con un solo comando, sin instalar Node.js ni PostgreSQL.
- **PostgreSQL:** los datos están relacionados entre sí, y una base de datos relacional ayuda a que no haya información inconsistente.
- **Un archivo de rutas por tabla:** el código está más ordenado y es más fácil encontrar errores.
- **Archivo .env:** la contraseña no queda escrita en el código.
- **Volumen de Docker:** los datos no se pierden al apagar los contenedores.
