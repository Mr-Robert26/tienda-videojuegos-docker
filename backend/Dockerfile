# Imagen ligera de Node.js (LTS)
FROM node:20-alpine

ENV NODE_ENV=production

# Carpeta de trabajo dentro del contenedor
WORKDIR /app

# Primero solo package*.json para aprovechar la caché de capas de Docker.
# Con package-lock.json se usa "npm ci" (versiones exactas y reproducibles).
COPY package*.json ./
RUN if [ -f package-lock.json ]; then npm ci --omit=dev; else npm install --omit=dev; fi \
    && npm cache clean --force

# Después el resto del código (index.js, db.js, routes/, utils/)
COPY --chown=node:node . .

# Ejecutar con el usuario sin privilegios que trae la imagen oficial
USER node

EXPOSE 3000

# node directo (no "npm start") para recibir SIGTERM y apagarse ordenadamente
CMD ["node", "index.js"]
