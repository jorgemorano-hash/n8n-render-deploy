# Guía de Despliegue de n8n en Render (Gratis) con Supabase

Esta guía recoge el paso a paso detallado del video "Instala N8N gratis con Render y Supabase".

## Paso 1: Configurar Supabase (Base de Datos)
Como el plan gratuito de Render borra tus archivos locales periódicamente, **n8n perdería tus flujos y contraseñas** si no usa una base de datos externa. Usaremos Supabase.

1. Ve a [Supabase](https://supabase.com/) y crea una cuenta gratuita.
2. Haz clic en **"New Project"**. Asigna un nombre y una contraseña segura (guarda esta contraseña, la necesitarás luego).
3. Espera unos minutos a que se instancie la base de datos.
4. En tu panel de Supabase, ve a **Settings -> Database** (o Project Settings -> Database).
5. Desplázate hacia abajo hasta la sección **"Connection pooling"** o **"Connection Parameters"**. Necesitarás estos 3 datos:
   - **Host** (ej: `aws-0-sa-east-1.pooler.supabase.com`)
   - **User** (ej: `postgres.xxxxxx`)
   - **Password** (la que creaste en el paso 2)

## Paso 2: Subir este código a GitHub
Render necesita conectarse a un repositorio para leer el `Dockerfile` y el `render.yaml`.

1. Crea un repositorio vacío y público o privado en GitHub.
2. Sube los archivos de esta carpeta (`Dockerfile` y `render.yaml`) a ese repositorio.

## Paso 3: Desplegar en Render
Gracias al archivo `render.yaml` que hemos creado, el despliegue es casi automático.

1. Entra a [Render](https://render.com/) e inicia sesión con GitHub.
2. En el Dashboard, haz clic en **New -> Blueprint**.
3. Selecciona el repositorio de GitHub que creaste en el Paso 2.
4. Render leerá el archivo `render.yaml`. Te pedirá que rellenes los campos que marcamos como secretos (`sync: false`):
   - `DB_POSTGRESDB_HOST`: Pega el host de Supabase.
   - `DB_POSTGRESDB_USER`: Pega el usuario de Supabase.
   - `DB_POSTGRESDB_PASSWORD`: Pega tu contraseña de Supabase.
5. Haz clic en **Apply** (Aplicar). Render empezará a compilar e instalar n8n. Esto puede tardar entre 5 y 10 minutos.

## Paso 4: Ajuste Final (Keep Alive)
El servidor gratuito de Render entra en "reposo" (se apaga) si no recibe tráfico durante 15 minutos. Para evitarlo:

1. Entra a tu nueva web (ej. `https://n8n-server.onrender.com`).
2. Crea tu cuenta de administrador de n8n.
3. Crea un nuevo **Flujo de Trabajo (Workflow)** en n8n.
4. Añade un nodo **Schedule Trigger** y configúralo para que se ejecute cada 10 minutos (Cron: `*/10 * * * *`).
5. Añade un nodo **HTTP Request** y configúralo para hacer un `GET` a la propia URL de tu servidor (`https://n8n-server.onrender.com`).
6. Activa el flujo. 

¡Listo! Con esto tu n8n estará despierto 24/7 y será 100% gratuito.
