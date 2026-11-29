# ─────────────── Build stage ───────────────
FROM node:22-slim AS builder
WORKDIR /app

# pnpm 12 vía corepack (corepack@0.35.0 evita el bug de dynamic import)
RUN npm install -g corepack@0.35.0 \
    && corepack enable \
    && corepack prepare pnpm@12.3.4 --activate

# Copia primero los manifiestos para aprovechar la caché de capas
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
COPY astro.config.mjs tsconfig.json ./

# Instala dependencias
RUN pnpm install --frozen-lockfile

# Copia el resto del código y construye
COPY src/ ./src/
COPY public/ ./public/
RUN pnpm run build

# ─────────────── Runtime stage ───────────────
# El sitio es estático (output: "static" en astro.config.mjs), así que lo
# servimos con nginx en vez de `astro preview` (que es un dev server y hace
# un deps-status-check de pnpm que puede fallar al arrancar el contenedor).
FROM nginx:alpine AS runtime

# nginx escuchando en 4321 (coincide con ports_exposes y los labels de traefik)
# + cabeceras de seguridad comunes en docker/security-headers.conf
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY docker/security-headers.conf /etc/nginx/security-headers.conf

# Solo copiamos el output estático del builder
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 4321
CMD ["nginx", "-g", "daemon off;"]
