FROM node:22-alpine

RUN apk update && apk add --no-cache build-base gcc autoconf automake zlib-dev libpng-dev nasm bash vips-dev git
WORKDIR /opt/app

# Configuración de Entorno
ARG NODE_ENV=development
ENV NODE_ENV=${NODE_ENV}
ENV PATH=/opt/app/node_modules/.bin:$PATH

# Crear el usuario node para seguridad
RUN chown -R node:node /opt/app
USER node

EXPOSE 1337

# El comando por defecto debe fallar, o simplemente mantener el contenedor vivo
CMD ["npm", "run", "develop"]