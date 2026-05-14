FROM docker.n8n.io/n8nio/n8n:latest

# Render requiere correr como un usuario no-root por seguridad, pero esta imagen ya lo gestiona
# El puerto expuesto internamente será el 5678
EXPOSE 5678

# El CMD por defecto de n8n ya levanta la aplicación
