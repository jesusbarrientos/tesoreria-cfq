# Usamos la imagen oficial de n8n como base
FROM n8nio/n8n:latest

# Cambiamos temporalmente a root para arreglar los permisos
USER root

# Creamos la carpeta donde montaremos el volumen de Railway
RUN mkdir -p /data

# Le damos la propiedad total de esa carpeta al usuario 'node'
RUN chown -R node:node /data

# Volvemos al usuario seguro 'node' para arrancar n8n
USER node

# Le decimos a n8n que use nuestra nueva carpeta con permisos
ENV N8N_USER_FOLDER=/data

# Arrancamos n8n
CMD ["n8n"]