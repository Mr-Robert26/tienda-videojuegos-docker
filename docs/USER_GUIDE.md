# Guía de uso

## Qué hace el sistema

Es una tienda de videojuegos en línea. Sirve para:

- Registrar los videojuegos que se venden.
- Registrar las empresas que hacen los juegos.
- Registrar a los usuarios.
- Registrar las compras. Cada compra genera un código de activación, como las claves que te dan al comprar un juego digital.

## Cómo entrar

Una vez que el proyecto está encendido, abre en el navegador:

- **Tienda:** http://localhost:8081
- **Swagger (para probar la API):** http://localhost:3000/api-docs

## La página de la tienda

Al entrar vas a ver:

- Arriba, unas tarjetas con el total de videojuegos, desarrolladoras, usuarios y licencias.
- Cuatro pestañas: **Catálogo**, **Desarrolladoras**, **Usuarios** y **Licencias**.
- En cada pestaña, un formulario para agregar y una tabla con los registros.

Arriba a la derecha está el botón para cambiar entre modo claro y modo oscuro. La página recuerda el modo que elegiste.

Arriba de la tabla hay un buscador y un filtro (por género, país, dominio de correo o usuario, según la pestaña) para encontrar registros rápido.

Cada vez que haces algo aparece un aviso abajo a la derecha: con ícono verde si salió bien y rojo si hubo un error.

### Agregar un videojuego

1. Entra a la pestaña **Catálogo**.
2. Escribe el título, el género y el precio.
3. Elige la desarrolladora de la lista.
4. Presiona **Agregar**.

### Agregar una desarrolladora

1. Entra a la pestaña **Desarrolladoras**.
2. Escribe el nombre de la empresa y el país.
3. Presiona **Agregar**.

### Agregar un usuario

1. Entra a la pestaña **Usuarios**.
2. Escribe un nickname y un correo.
3. Presiona **Agregar**.

### Registrar una compra

1. Entra a la pestaña **Licencias**.
2. Elige el usuario y el videojuego.
3. Deja vacío el campo del código para que se genere solo.
4. Presiona **Agregar**.

### Editar

1. En la tabla, presiona **Editar** en el registro que quieres cambiar.
2. Cambia los datos en el formulario.
3. Presiona **Guardar**, o **Cancelar** si ya no quieres cambiarlo.

### Eliminar

1. En la tabla, presiona **Eliminar**.
2. Confirma en la ventana que aparece.

No se puede eliminar una desarrolladora que tenga juegos, ni un juego o un usuario que tenga compras. Si lo intentas, sale un aviso rojo.

## Usar Swagger

En http://localhost:3000/api-docs están todas las operaciones de la API.

1. Abre la operación que quieres probar, por ejemplo **GET /api/videojuegos**.
2. Presiona **Try it out**.
3. Si te pide datos, llénalos. Ya vienen ejemplos.
4. Presiona **Execute** y abajo verás la respuesta.

## Ejemplos de peticiones

Estos ejemplos se pueden probar en Hoppscotch o en Swagger.

**Ver todos los videojuegos**

```
GET http://localhost:3000/api/videojuegos
```

**Agregar un videojuego**

```
POST http://localhost:3000/api/videojuegos
```

```json
{
  "titulo": "Hollow Knight Silksong",
  "genero": "Metroidvania",
  "precio": 399,
  "desarrolladora_id": 11
}
```

**Modificar un videojuego**

```
PUT http://localhost:3000/api/videojuegos/5
```

```json
{
  "titulo": "Elden Ring GOTY",
  "genero": "RPG",
  "precio": 1499,
  "desarrolladora_id": 5
}
```

**Eliminar un videojuego**

```
DELETE http://localhost:3000/api/videojuegos/11
```

**Agregar un usuario**

```
POST http://localhost:3000/api/usuarios
```

```json
{
  "nickname": "samus_aran",
  "correo": "samus.aran@gmail.com"
}
```

**Registrar una compra**

```
POST http://localhost:3000/api/licencias
```

```json
{
  "usuario_id": 3,
  "videojuego_id": 5
}
```

## Qué significan las respuestas

| Código | Significado |
|---|---|
| 200 | Todo salió bien |
| 201 | Se creó el registro |
| 400 | Faltan datos o están mal escritos |
| 404 | No existe ese registro |
| 409 | El dato ya existe, o no se puede borrar porque otros registros dependen de él |
| 500 | Error del servidor |

## Errores comunes

| Mensaje | Qué hacer |
|---|---|
| No se pudo conectar con la API | Revisa que el proyecto esté encendido |
| Los campos son obligatorios | Llena todos los campos |
| El precio debe ser un número mayor a 0 | Escribe un precio mayor a 0 |
| El correo no tiene un formato válido | Escribe un correo como nombre@correo.com |
| Registro duplicado | Ese nickname, correo, empresa o código ya existe; usa otro |
| La referencia no existe | El usuario, juego o desarrolladora que elegiste no existe |
| No se puede eliminar | Primero borra los registros que dependen de él |
| No encontrado | No hay ningún registro con ese id |
