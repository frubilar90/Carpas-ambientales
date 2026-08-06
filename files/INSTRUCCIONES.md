# Cómo dejar el sitio funcionando con base de datos

Tienes 3 archivos: `index.html` (sitio público), `admin.html` (panel para
subir fotos), `supabase-setup.sql` (crea la base de datos). Sigue estos
pasos en orden — toma unos 15 minutos la primera vez.

## 1. Crear el proyecto en Supabase (gratis)

1. Entra a https://supabase.com y crea una cuenta.
2. "New project" → ponle un nombre (ej: `obra-y-detalle`) → elige una
   contraseña para la base de datos (guárdala) → crea el proyecto.
3. Espera 1-2 minutos mientras se aprovisiona.

## 2. Crear la tabla de fotos

1. En el menú lateral, ve a **SQL Editor** → **New query**.
2. Abre `supabase-setup.sql`, copia todo el contenido, pégalo ahí y
   presiona **Run**. Esto crea la tabla `portfolio_items` con sus
   permisos.

## 3. Crear el almacenamiento de fotos

1. Ve a **Storage** → **New bucket**.
2. Nombre exacto: `portfolio`. Activa la opción **Public bucket**.
   Crea el bucket.
3. Vuelve a **SQL Editor** y ejecuta la segunda mitad de
   `supabase-setup.sql` (las 3 políticas de `storage.objects`) si no
   se ejecutaron ya en el paso 2.

## 4. Crear tu usuario para entrar al panel

1. Ve a **Authentication** → **Users** → **Add user**.
2. Pon tu correo y una contraseña. Con esto vas a entrar a
   `admin.html`.

## 5. Conectar los archivos a tu proyecto

1. Ve a **Project Settings** (ícono de engranaje) → **API**.
2. Copia el valor de **Project URL** y **anon public key**.
3. Abre `admin.html`, busca `SUPABASE_URL` y `SUPABASE_ANON_KEY` cerca
   del final del archivo, y pega tus valores ahí.
4. Haz exactamente lo mismo en `index.html` (también tiene esas dos
   líneas, cerca del final).

## 6. Probar en tu computador

Abre `admin.html` con doble clic, entra con tu correo y contraseña,
sube una foto de prueba. Luego abre `index.html` y debería aparecer
en la galería.

## 7. Subir todo a Hostinger/GoDaddy

Sube estos archivos por el Administrador de Archivos o FTP de tu
hosting, a la carpeta raíz del sitio (normalmente `public_html`):

- `index.html`
- `admin.html`

No necesitas subir `supabase-setup.sql` — ese solo se usa una vez,
dentro de Supabase.

## Notas importantes

- **admin.html no es 100% privado por sí solo**: cualquiera que
  conozca la URL puede abrir la página de login, pero sin tu correo y
  contraseña no puede guardar ni borrar nada (la base de datos lo
  bloquea). Si quieres una capa extra, puedes protegerla con una
  contraseña adicional a nivel de carpeta desde el panel de tu
  hosting.
- El plan gratis de Supabase alcanza sobradamente para un sitio de
  portafolio (hasta 500 MB de base de datos y 1 GB de almacenamiento
  de fotos).
- Si en algún momento cambias de hosting, no tienes que tocar nada de
  Supabase — solo vuelve a subir los mismos dos archivos al nuevo
  hosting.
